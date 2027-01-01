using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.IO;
using System.Net;
using System.Net.NetworkInformation;
using System.Net.Sockets;
using System.Text;
using System.Threading;

namespace RaftPort
{
    // Pure C# LAN transport for Raft 1.1.01 message pipeline.
    // Carries LZ4-compressed SerializeFast payloads between local Wi-Fi / hotspot peers.
    // Never contacts any internet server (Steam / PlayFab / cloud scripts all bypassed in LAN mode).
    public static class LanTransport
    {
        public const int TcpPort = 47555;
        public const int DiscoveryPort = 47556;
        public const int UdpGamePort = 47557;
        public const int MaxPlayers = 10;

        private const byte FrameHello = 1;
        private const byte FrameWelcome = 2;
        private const byte FrameData = 3;
        private const byte FrameBye = 4;

        private const int EvWelcome = 1;
        private const int EvPeerConnected = 2;
        private const int EvPeerDisconnected = 3;
        private const int EvData = 4;
        private const int EvConnectFailed = 5;
        private const int EvDisconnectedFromHost = 6;

        private sealed class LanEvent
        {
            public int Kind;
            public ulong IdA;
            public ulong IdB;
            public int IntA;
            public string Text;
            public byte[] Bytes;
        }

        private sealed class PeerConn
        {
            public ulong PeerId;
            public string Name = "Player";
            public TcpClient Client;
            public NetworkStream Stream;
            public object WriteLock = new object();
            public volatile bool Closed;
            public IPEndPoint UdpEndPoint;
            public long LastUdpTicks;
            public int HostSeq; // unused placeholder kept for clarity

            public void Close()
            {
                Closed = true;
                try { Stream?.Close(); } catch { }
                try { Client?.Close(); } catch { }
            }
        }

        public sealed class LanRoomInfo
        {
            public string Name = "Raft LAN";
            public string HostName = "Host";
            public string Ip = "";
            public int Players = 1;
            public int MaxPlayers = 10;
            public float LastSeenRealtime;
        }

        public static bool IsHost { get; private set; }
        public static bool SessionActive { get; private set; }
        public static bool DiscoveryRunning { get { return _discoverySocket != null; } }
        public static string StatusText = "Idle";
        public static string LastRoomName = "Raft LAN";
        public static int GameMode = 0;
        public static int HostUdpPort = UdpGamePort;

        private static readonly object _stateLock = new object();
        private static readonly ConcurrentQueue<LanEvent> _events = new ConcurrentQueue<LanEvent>();
        public static bool HasPendingEvents { get { return !_events.IsEmpty; } }

        // Exposed strongly-typed callback interface so Raft_Network can subscribe cleanly.
        public interface IEventSink
        {
            void OnLanWelcome(ulong assignedId, ulong hostId, int gameMode, int maxPlayers);
            void OnLanPeerConnected(ulong peerId);
            void OnLanPeerDisconnected(ulong peerId);
            void OnLanData(ulong fromId, byte[] messageBytes);
            void OnLanConnectFailed(string error);
            void OnLanHostDisconnected();
        }

        private static IEventSink _sink;

        private static TcpListener _tcpListener;
        private static UdpClient _discoverySocket;
        private static UdpClient _udpGameSocket;
        private static IPEndPoint _hostUdpRemote; // client -> host UDP target
        private static ulong _hostLocalId;
        private static ulong _localPeerId;
        private static ulong _nextPeerId = 0x4C41000000000000UL;
        private static string _roomName = "Raft LAN";
        private static string _localPlayerName = "Player";
        private static string _clientConnectIp = "";
        private static int _clientTcpAssignedUdpPort = UdpGamePort;

        private static readonly List<PeerConn> _peers = new List<PeerConn>();
        private static readonly Dictionary<ulong, PeerConn> _peerById = new Dictionary<ulong, PeerConn>();
        private static readonly Dictionary<string, LanRoomInfo> _rooms = new Dictionary<string, LanRoomInfo>();
        private static readonly List<LanRoomInfo> _roomSnapshot = new List<LanRoomInfo>();

        private static Thread _acceptThread;
        private static Thread _udpRecvThread;
        private static Thread _discoveryThread;
        private static volatile bool _stopping;
        private static readonly List<Thread> _extraThreads = new List<Thread>();

        public static bool SessionActiveOrConnecting
        {
            get { return SessionActive || (_discoverySocket != null && _clientConnectIp != null && _clientConnectIp.Length > 0); }
        }

        public static string LocalIpAddress
        {
            get
            {
                try
                {
                    var nics = NetworkInterface.GetAllNetworkInterfaces();
                    string fallback = null;
                    foreach (var nic in nics)
                    {
                        if (nic.OperationalStatus != OperationalStatus.Up) continue;
                        string type = nic.NetworkInterfaceType.ToString();
                        var props = nic.GetIPProperties();
                        foreach (var ua in props.UnicastAddresses)
                        {
                            if (ua.Address.AddressFamily != AddressFamily.InterNetwork) continue;
                            string ip = ua.Address.ToString();
                            if (ip.StartsWith("127.")) continue;
                            if (type == "Wireless80211" || type == "Ethernet") return ip;
                            if (fallback == null) fallback = ip;
                        }
                    }
                    if (fallback != null) return fallback;
                    var addrs = Dns.GetHostAddresses(Dns.GetHostName());
                    foreach (var a in addrs)
                    {
                        if (a.AddressFamily == AddressFamily.InterNetwork && !a.ToString().StartsWith("127."))
                            return a.ToString();
                    }
                }
                catch { }
                return "unknown";
            }
        }

        public static List<LanRoomInfo> GetRoomsSnapshot()
        {
            lock (_rooms)
            {
                float now = UnityEngine.Time.realtimeSinceStartup;
                _roomSnapshot.Clear();
                foreach (var kv in _rooms)
                {
                    if (now - kv.Value.LastSeenRealtime < 7f)
                        _roomSnapshot.Add(new LanRoomInfo
                        {
                            Name = kv.Value.Name,
                            HostName = kv.Value.HostName,
                            Ip = kv.Value.Ip,
                            Players = kv.Value.Players,
                            MaxPlayers = kv.Value.MaxPlayers,
                            LastSeenRealtime = kv.Value.LastSeenRealtime
                        });
                }
            }
            return _roomSnapshot;
        }

        public static int ConnectedPeerCount
        {
            get { lock (_peers) return _peers.Count; }
        }

        // ---------------- Discovery only (main menu browsing) ----------------
        public static void StartDiscovery()
        {
            if (_discoverySocket != null) return;
            try
            {
                UdpClient d = CreateBoundUdp(DiscoveryPort, true);
                _discoverySocket = d;
                _stopping = false;
                _discoveryThread = new Thread(() => DiscoveryLoop(d));
                _discoveryThread.IsBackground = true;
                _discoveryThread.Start();
            }
            catch (Exception e)
            {
                UnityEngine.Debug.LogWarning("[LAN] StartDiscovery failed: " + e.Message);
            }
        }

        private static UdpClient CreateBoundUdp(int preferredPort, bool reuse)
        {
            UdpClient u = new UdpClient(AddressFamily.InterNetwork);
            try
            {
                if (reuse)
                {
                    u.Client.SetSocketOption(SocketOptionLevel.Socket, SocketOptionName.ReuseAddress, true);
                    try { u.Client.ExclusiveAddressUse = false; } catch { }
                }
                u.Client.Bind(new IPEndPoint(IPAddress.Any, preferredPort));
            }
            catch
            {
                try
                {
                    u.Client.SetSocketOption(SocketOptionLevel.Socket, SocketOptionName.ReuseAddress, true);
                    u.Client.Bind(new IPEndPoint(IPAddress.Any, 0));
                }
                catch
                {
                    u.Close();
                    throw;
                }
            }
            try { u.EnableBroadcast = true; } catch { }
            return u;
        }

        // ---------------- Host ----------------
        public static bool StartHost(string roomName, int gameMode, ulong hostLocalId)
        {
            lock (_stateLock)
            {
                StopGameSocketsOnly();
                _stopping = false;
                _roomName = string.IsNullOrEmpty(roomName) ? "Raft LAN" : roomName;
                LastRoomName = _roomName;
                GameMode = gameMode;
                _hostLocalId = hostLocalId != 0UL ? hostLocalId : 1UL;
                _localPeerId = _hostLocalId;
                IsHost = true;
                SessionActive = true;
                _clientConnectIp = "";

                try
                {
                    _tcpListener = new TcpListener(IPAddress.Any, TcpPort);
                    _tcpListener.Start(16);
                }
                catch (Exception e)
                {
                    StatusText = "Host TCP bind failed: " + e.Message;
                    UnityEngine.Debug.LogError("[LAN] " + StatusText);
                    StopGameSocketsOnly();
                    SessionActive = false;
                    IsHost = false;
                    return false;
                }

                UdpClient udp = null;
                try
                {
                    udp = CreateBoundUdp(UdpGamePort, true);
                    _udpGameSocket = udp;
                    HostUdpPort = ((IPEndPoint)udp.Client.LocalEndPoint).Port;
                }
                catch (Exception e)
                {
                    UnityEngine.Debug.LogWarning("[LAN] UDP game bind failed (will use TCP only): " + e.Message);
                }

                StartDiscovery();

                _acceptThread = new Thread(AcceptLoop);
                _acceptThread.IsBackground = true;
                _acceptThread.Start();

                if (udp != null)
                {
                    _udpRecvThread = new Thread(() => UdpGameLoop(udp, true));
                    _udpRecvThread.IsBackground = true;
                    _udpRecvThread.Start();
                }

                StatusText = "Hosting " + _roomName;
                UnityEngine.Debug.Log("[LAN] Host started room=" + _roomName + " id=" + _hostLocalId + " port=" + TcpPort + " udp=" + HostUdpPort);
                return true;
            }
        }

        private static void AcceptLoop()
        {
            TcpListener listener = _tcpListener;
            while (!_stopping && listener != null)
            {
                TcpClient client;
                try { client = listener.AcceptTcpClient(); }
                catch
                {
                    if (_stopping) break;
                    Thread.Sleep(100);
                    continue;
                }
                Thread t = new Thread(() => HandleHostClient(client));
                t.IsBackground = true;
                lock (_extraThreads) _extraThreads.Add(t);
                t.Start();
            }
        }

        private static void HandleHostClient(TcpClient client)
        {
            PeerConn pc = null;
            try
            {
                client.NoDelay = true;
                client.ReceiveTimeout = 20000;
                NetworkStream ns = client.GetStream();
                // Read HELLO frame (max 4KB)
                byte[] typeB = new byte[1];
                if (!ReadExact(ns, typeB, 0, 1)) { client.Close(); return; }
                if (typeB[0] != FrameHello) { client.Close(); return; }
                byte[] lenB = new byte[4];
                if (!ReadExact(ns, lenB, 0, 4)) { client.Close(); return; }
                int nameLen = BitConverter.ToInt32(lenB, 0);
                if (nameLen < 0 || nameLen > 256) { client.Close(); return; }
                byte[] nameBytes = new byte[nameLen];
                if (!ReadExact(ns, nameBytes, 0, nameLen)) { client.Close(); return; }
                string pName = Encoding.UTF8.GetString(nameBytes);

                ulong assigned;
                lock (_peers)
                {
                    if (_peers.Count >= MaxPlayers - 1)
                    {
                        // Room full: still send a Fail-style welcome? Better close so client times out fast with message.
                        client.Close();
                        return;
                    }
                    assigned = _nextPeerId;
                    _nextPeerId += 0x100UL;
                    pc = new PeerConn { PeerId = assigned, Name = pName, Client = client, Stream = ns };
                    _peers.Add(pc);
                    _peerById[assigned] = pc;
                }
                client.ReceiveTimeout = 0;

                // WELCOME: [id(8)][hostId(8)][gameMode(4)][maxPlayers(4)][udpPort(4)]
                MemoryStream ms = new MemoryStream();
                byte[] tmp8;
                tmp8 = BitConverter.GetBytes(assigned); ms.Write(tmp8, 0, 8);
                tmp8 = BitConverter.GetBytes(_hostLocalId); ms.Write(tmp8, 0, 8);
                tmp8 = BitConverter.GetBytes(GameMode); ms.Write(tmp8, 0, 4);
                tmp8 = BitConverter.GetBytes(MaxPlayers); ms.Write(tmp8, 0, 4);
                tmp8 = BitConverter.GetBytes(HostUdpPort); ms.Write(tmp8, 0, 4);
                WriteTcpFrame(pc, FrameWelcome, ms.ToArray());

                _events.Enqueue(new LanEvent { Kind = EvPeerConnected, IdA = assigned });
                ReadPeerTcpLoop(pc);
            }
            catch (Exception)
            {
                // peer disconnected / socket closed
            }
            finally
            {
                if (pc != null)
                {
                    bool removed = false;
                    lock (_peers)
                    {
                        removed = _peers.Remove(pc);
                        _peerById.Remove(pc.PeerId);
                    }
                    pc.Close();
                    if (removed && !_stopping)
                        _events.Enqueue(new LanEvent { Kind = EvPeerDisconnected, IdA = pc.PeerId });
                }
                else
                {
                    try { client.Close(); } catch { }
                }
            }
        }

        private static void ReadPeerTcpLoop(PeerConn pc)
        {
            NetworkStream ns = pc.Stream;
            byte[] header = new byte[5];
            while (!_stopping && !pc.Closed)
            {
                if (!ReadExact(ns, header, 0, 5)) break;
                byte type = header[0];
                int bodyLen = BitConverter.ToInt32(header, 1);
                if (bodyLen < 0 || bodyLen > 32 * 1024 * 1024) break;
                byte[] body = new byte[bodyLen];
                if (bodyLen > 0 && !ReadExact(ns, body, 0, bodyLen)) break;

                if (type == FrameData && body.Length >= 24)
                {
                    ulong senderId = BitConverter.ToUInt64(body, 0);
                    ulong targetId = BitConverter.ToUInt64(body, 8);
                    ulong excludeId = BitConverter.ToUInt64(body, 16);
                    // Never trust client spoofing another sender ID.
                    if (senderId != pc.PeerId) continue;

                    // Deliver to host itself if target is 0 or host.
                    if (targetId == 0UL || targetId == _hostLocalId)
                    {
                        byte[] lz4 = new byte[body.Length - 24];
                        Buffer.BlockCopy(body, 24, lz4, 0, lz4.Length);
                        _events.Enqueue(new LanEvent { Kind = EvData, IdA = senderId, Bytes = lz4 });
                    }
                    // Relay to other TCP peers (host relays peer-to-peer / client broadcasts).
                    ForwardTcpData(pc, senderId, targetId, excludeId, body, 24, lz4Len(body));
                }
                else if (type == FrameBye)
                {
                    break;
                }
            }
        }

        private static int lz4Len(byte[] body) { return body.Length - 24; }

        private static void ForwardTcpData(PeerConn senderConn, ulong senderId, ulong targetId, ulong excludeId, byte[] body, int offset, int count)
        {
            List<PeerConn> targets = new List<PeerConn>();
            lock (_peers)
            {
                foreach (var p in _peers)
                {
                    if (p.Closed || p == senderConn) continue;
                    if (excludeId != 0UL && p.PeerId == excludeId) continue;
                    if (targetId != 0UL && p.PeerId != targetId) continue;
                    targets.Add(p);
                }
            }
            foreach (var t in targets)
                WriteTcpRawFrame(t, FrameData, body, offset, count);
        }

        private static bool ReadExact(Stream s, byte[] buf, int offset, int count)
        {
            try
            {
                while (count > 0)
                {
                    int r = s.Read(buf, offset, count);
                    if (r <= 0) return false;
                    offset += r;
                    count -= r;
                }
                return true;
            }
            catch { return false; }
        }

        private static void WriteTcpFrame(PeerConn pc, byte type, byte[] body)
        {
            WriteTcpRawFrame(pc, type, body, 0, body != null ? body.Length : 0);
        }

        private static void WriteTcpRawFrame(PeerConn pc, byte type, byte[] src, int offset, int count)
        {
            if (pc == null || pc.Closed || pc.Stream == null) return;
            byte[] frame = new byte[5 + count];
            frame[0] = type;
            byte[] lb = BitConverter.GetBytes(count);
            Buffer.BlockCopy(lb, 0, frame, 1, 4);
            if (count > 0) Buffer.BlockCopy(src, offset, frame, 5, count);
            lock (pc.WriteLock)
            {
                try
                {
                    pc.Stream.Write(frame, 0, frame.Length);
                }
                catch
                {
                    pc.Closed = true;
                    try { pc.Client.Close(); } catch { }
                }
            }
        }

        // ---------------- Client ----------------
        public static void ConnectClient(string hostIp, string playerName)
        {
            lock (_stateLock)
            {
                StopGameSocketsOnly();
                _stopping = false;
                _clientConnectIp = hostIp;
                _localPlayerName = string.IsNullOrEmpty(playerName) ? "Player" : playerName;
                IsHost = false;
                SessionActive = false;

                // Ensure discovery socket is running for receiving any async responses / rooms.
                StartDiscovery();

                Thread t = new Thread(() => ClientConnectThread(hostIp));
                t.IsBackground = true;
                t.Start();
            }
        }

        private static void ClientConnectThread(string hostIp)
        {
            TcpClient client = null;
            try
            {
                IPAddress ipAddr;
                if (!IPAddress.TryParse(hostIp, out ipAddr))
                {
                    var resolved = Dns.GetHostAddresses(hostIp);
                    ipAddr = null;
                    foreach (var a in resolved) if (a.AddressFamily == AddressFamily.InterNetwork) { ipAddr = a; break; }
                    if (ipAddr == null) throw new Exception("Cannot resolve IP: " + hostIp);
                }

                client = new TcpClient(AddressFamily.InterNetwork);
                client.NoDelay = true;
                IAsyncResult ar = client.BeginConnect(ipAddr, TcpPort, null, null);
                bool ok = ar.AsyncWaitHandle.WaitOne(TimeSpan.FromSeconds(6));
                if (!ok) { try { client.Close(); } catch { } throw new Exception("连接超时（请确认房主已开启局域网房间且同一 Wi-Fi）"); }
                client.EndConnect(ar);

                NetworkStream ns = client.GetStream();
                byte[] nameBytes = Encoding.UTF8.GetBytes(_localPlayerName);
                MemoryStream hm = new MemoryStream();
                hm.Write(nameBytes, 0, nameBytes.Length);

                // Send HELLO raw (unframed header differs from WriteTcpRawFrame, build exact stream)
                using (MemoryStream raw = new MemoryStream())
                {
                    raw.WriteByte(FrameHello);
                    byte[] nb = BitConverter.GetBytes((int)hm.Length);
                    raw.Write(nb, 0, 4);
                    raw.Write(hm.GetBuffer(), 0, (int)hm.Length);
                    byte[] all = raw.ToArray();
                    ns.Write(all, 0, all.Length);
                }

                // Await WELCOME frame
                byte[] head = new byte[5];
                if (!ReadExact(ns, head, 0, 5) || head[0] != FrameWelcome)
                    throw new Exception("房主未响应握手（房间可能已满或版本不一致）");
                int blen = BitConverter.ToInt32(head, 1);
                if (blen < 28) throw new Exception("握手数据长度异常");
                byte[] body = new byte[blen];
                if (!ReadExact(ns, body, 0, blen)) throw new Exception("握手被中断");

                ulong assigned = BitConverter.ToUInt64(body, 0);
                ulong hostId = BitConverter.ToUInt64(body, 8);
                int gm = BitConverter.ToInt32(body, 16);
                int maxP = BitConverter.ToInt32(body, 20);
                int udpPort = BitConverter.ToInt32(body, 24);

                PeerConn serverPc = new PeerConn { PeerId = hostId, Name = "Host", Client = client, Stream = ns };
                client.ReceiveTimeout = 0;

                lock (_peers)
                {
                    _peers.Clear();
                    _peerById.Clear();
                    _peers.Add(serverPc);
                    _peerById[hostId] = serverPc;
                }
                _hostLocalId = hostId;
                _localPeerId = assigned;
                _clientTcpAssignedUdpPort = udpPort;
                _clientConnectIp = ipAddr.ToString();
                _hostUdpRemote = new IPEndPoint(ipAddr, udpPort);
                GameMode = gm;
                IsHost = false;
                SessionActive = true;

                // Client UDP unreliable socket (ephemeral local port, sends keepalives so host learns our endpoint)
                UdpClient cu = CreateBoundUdp(0, false);
                _udpGameSocket = cu;
                Thread ut = new Thread(() => UdpGameLoop(cu, false));
                ut.IsBackground = true;
                ut.Start();
                Thread ka = new Thread(ClientUdpKeepAliveLoop);
                ka.IsBackground = true;
                ka.Start();

                _events.Enqueue(new LanEvent { Kind = EvWelcome, IdA = assigned, IdB = hostId, IntA = gm });

                // Read TCP frames from server
                ClientTcpReadLoop(serverPc);
            }
            catch (Exception e)
            {
                _events.Enqueue(new LanEvent { Kind = EvConnectFailed, Text = e.Message });
                try { if (client != null) client.Close(); } catch { }
            }
        }

        private static void ClientUdpKeepAliveLoop()
        {
            while (!_stopping && SessionActive && !IsHost)
            {
                try
                {
                    UdpClient u = _udpGameSocket;
                    if (u != null && _hostUdpRemote != null)
                    {
                        byte[] ping = new byte[13];
                        ping[0] = 0x43; // keepalive marker
                        Buffer.BlockCopy(BitConverter.GetBytes(_localPeerId), 0, ping, 1, 8);
                        // remaining 4 zero bytes
                        u.Send(ping, ping.Length, _hostUdpRemote);
                    }
                }
                catch { }
                Thread.Sleep(1000);
            }
        }

        private static void ClientTcpReadLoop(PeerConn serverPc)
        {
            NetworkStream ns = serverPc.Stream;
            byte[] header = new byte[5];
            while (!_stopping && SessionActive)
            {
                if (!ReadExact(ns, header, 0, 5)) break;
                byte type = header[0];
                int bodyLen = BitConverter.ToInt32(header, 1);
                if (bodyLen < 0 || bodyLen > 32 * 1024 * 1024) break;
                byte[] body = new byte[bodyLen];
                if (bodyLen > 0 && !ReadExact(ns, body, 0, bodyLen)) break;

                if (type == FrameData && body.Length >= 24)
                {
                    ulong senderId = BitConverter.ToUInt64(body, 0);
                    byte[] lz4 = new byte[body.Length - 24];
                    Buffer.BlockCopy(body, 24, lz4, 0, lz4.Length);
                    _events.Enqueue(new LanEvent { Kind = EvData, IdA = senderId, Bytes = lz4 });
                }
                else if (type == FrameBye)
                {
                    break;
                }
            }
            if (!_stopping && SessionActive)
            {
                _events.Enqueue(new LanEvent { Kind = EvDisconnectedFromHost });
            }
        }

        // ---------------- UDP game datagrams ----------------
        // Format: [0x42][senderId(8)][targetId(8)][excludeId(8)][lz4Len(4)][lz4Bytes...]
        // targetId==0 means broadcast to all players; the host relays broadcast datagrams to other clients.
        private const int UdpGameHeaderSize = 29;
        private static void UdpGameLoop(UdpClient socket, bool isHost)
        {
            while (!_stopping)
            {
                IPEndPoint ep = null;
                byte[] data;
                try { data = socket.Receive(ref ep); }
                catch
                {
                    if (_stopping) break;
                    Thread.Sleep(20);
                    continue;
                }
                if (data == null || data.Length < 13 || ep == null) continue;

                if (data[0] == 0x43)
                {
                    // Keepalive / endpoint registration from known connected peer
                    ulong sid = BitConverter.ToUInt64(data, 1);
                    if (isHost && SessionActive)
                    {
                        lock (_peers)
                        {
                            foreach (var p in _peers)
                            {
                                if (p.PeerId == sid && !p.Closed)
                                {
                                    p.UdpEndPoint = ep;
                                    p.LastUdpTicks = DateTime.UtcNow.Ticks;
                                    break;
                                }
                            }
                        }
                    }
                    continue;
                }

                if (data[0] != 0x42 || data.Length < UdpGameHeaderSize) continue;
                ulong senderId = BitConverter.ToUInt64(data, 1);
                ulong targetId = BitConverter.ToUInt64(data, 9);
                ulong excludeId = BitConverter.ToUInt64(data, 17);
                int lz4Len = BitConverter.ToInt32(data, 25);
                if (lz4Len < 0 || UdpGameHeaderSize + lz4Len > data.Length) continue;

                byte[] lz4 = new byte[lz4Len];
                Buffer.BlockCopy(data, UdpGameHeaderSize, lz4, 0, lz4Len);

                if (isHost)
                {
                    // Only accept UDP from TCP-connected peers; bind/update their UDP endpoint by senderId.
                    PeerConn owner = null;
                    lock (_peers)
                    {
                        if (_peerById.TryGetValue(senderId, out owner) && owner != null)
                        {
                            owner.UdpEndPoint = ep;
                            owner.LastUdpTicks = DateTime.UtcNow.Ticks;
                        }
                    }
                    if (owner == null) continue; // drop unauthenticated UDP datagrams

                    // Deliver locally only when addressed to host or broadcast.
                    if (targetId == 0UL || targetId == _hostLocalId)
                    {
                        _events.Enqueue(new LanEvent { Kind = EvData, IdA = senderId, Bytes = lz4 });
                    }

                    // Relay unreliable broadcasts (and targeted datagrams) to other connected clients.
                    if (targetId == 0UL || (targetId != 0UL && targetId != _hostLocalId))
                    {
                        List<PeerConn> relays = new List<PeerConn>();
                        lock (_peers)
                        {
                            foreach (var p in _peers)
                            {
                                if (p.Closed || p.UdpEndPoint == null) continue;
                                if (p.PeerId == senderId) continue;
                                if (excludeId != 0UL && p.PeerId == excludeId) continue;
                                if (targetId != 0UL && p.PeerId != targetId) continue;
                                relays.Add(p);
                            }
                        }
                        foreach (var p in relays)
                        {
                            try { socket.Send(data, data.Length, p.UdpEndPoint); } catch { }
                        }
                    }
                }
                else
                {
                    // Client: accept only from host's UDP port / IP.
                    if (_hostUdpRemote != null && !ep.Equals(_hostUdpRemote)) continue;
                    if (targetId != 0UL && targetId != _localPeerId && targetId != LocalSteamID) continue;
                    _events.Enqueue(new LanEvent { Kind = EvData, IdA = senderId, Bytes = lz4 });
                }
            }
        }

        // ---------------- Outgoing game data ----------------
        // Caller passes serialized Message bytes (uncompressed); this method compresses & sends.
        public static void SendGameMessage(ulong senderId, ulong targetId, ulong excludeId, byte[] rawMessageBytes, bool reliable)
        {
            if (targetId == senderId) return;
            if (rawMessageBytes == null || rawMessageBytes.Length == 0) return;

            byte[] compDst = new byte[LZ4Unity.CompressBound(rawMessageBytes.Length)];
            int clen = LZ4Unity.Compress(rawMessageBytes, ref compDst);
            if (clen <= 0) return;
            byte[] comp = new byte[clen];
            Buffer.BlockCopy(compDst, 0, comp, 0, clen);

            if (reliable)
            {
                SendTcpData(senderId, targetId, excludeId, comp);
                return;
            }

            // BestEffort over UDP (fallback to TCP if oversized for UDP).
            if (comp.Length > 60000)
            {
                SendTcpData(senderId, targetId, excludeId, comp);
                return;
            }

            UdpClient u = _udpGameSocket;
            if (u == null)
            {
                SendTcpData(senderId, targetId, excludeId, comp);
                return;
            }

            byte[] pkt = new byte[UdpGameHeaderSize + comp.Length];
            pkt[0] = 0x42;
            Buffer.BlockCopy(BitConverter.GetBytes(senderId), 0, pkt, 1, 8);
            Buffer.BlockCopy(BitConverter.GetBytes(targetId), 0, pkt, 9, 8);
            Buffer.BlockCopy(BitConverter.GetBytes(excludeId), 0, pkt, 17, 8);
            Buffer.BlockCopy(BitConverter.GetBytes(comp.Length), 0, pkt, 25, 4);
            Buffer.BlockCopy(comp, 0, pkt, UdpGameHeaderSize, comp.Length);

            try
            {
                if (IsHost)
                {
                    List<PeerConn> targets = new List<PeerConn>();
                    lock (_peers)
                    {
                        foreach (var p in _peers)
                        {
                            if (p.Closed || p.UdpEndPoint == null) continue;
                            if (excludeId != 0UL && p.PeerId == excludeId) continue;
                            if (targetId != 0UL && p.PeerId != targetId) continue;
                            targets.Add(p);
                        }
                    }
                    foreach (var p in targets)
                    {
                        try { u.Send(pkt, pkt.Length, p.UdpEndPoint); } catch { }
                    }
                }
                else
                {
                    if (_hostUdpRemote != null) u.Send(pkt, pkt.Length, _hostUdpRemote);
                }
            }
            catch { }
        }

        private static void SendTcpData(ulong senderId, ulong targetId, ulong excludeId, byte[] comp)
        {
            if (IsHost)
            {
                if (targetId == 0UL)
                {
                    // Broadcast to all connected peers except excludeId
                    SendTcpRawToMatching(senderId, 0UL, excludeId, comp);
                }
                else if (targetId == _hostLocalId)
                {
                    // Handled by local loopback before calling transport normally.
                    return;
                }
                else
                {
                    SendTcpRawToMatching(senderId, targetId, 0UL, comp);
                }
            }
            else
            {
                PeerConn srv = null;
                lock (_peers) { if (_peers.Count > 0) srv = _peers[0]; }
                if (srv != null) WriteTcpDataFrame(srv, senderId, targetId, excludeId, comp);
            }
        }

        private static void SendTcpRawToMatching(ulong senderId, ulong targetId, ulong excludeId, byte[] comp)
        {
            List<PeerConn> targets = new List<PeerConn>();
            lock (_peers)
            {
                foreach (var p in _peers)
                {
                    if (p.Closed) continue;
                    if (excludeId != 0UL && p.PeerId == excludeId) continue;
                    if (targetId != 0UL && p.PeerId != targetId) continue;
                    targets.Add(p);
                }
            }
            foreach (var t in targets)
                WriteTcpDataFrame(t, senderId, targetId, excludeId, comp);
        }

        private static void WriteTcpDataFrame(PeerConn pc, ulong senderId, ulong targetId, ulong excludeId, byte[] comp)
        {
            byte[] body = new byte[24 + comp.Length];
            Buffer.BlockCopy(BitConverter.GetBytes(senderId), 0, body, 0, 8);
            Buffer.BlockCopy(BitConverter.GetBytes(targetId), 0, body, 8, 8);
            Buffer.BlockCopy(BitConverter.GetBytes(excludeId), 0, body, 16, 8);
            Buffer.BlockCopy(comp, 0, body, 24, comp.Length);
            WriteTcpRawFrame(pc, FrameData, body, 0, body.Length);
        }

        // ---------------- Discovery loop ----------------
        private static void DiscoveryLoop(UdpClient d)
        {
            List<IPEndPoint> bcastTargets = BuildBroadcastTargets();
            int tick = 0;
            while (!_stopping && _discoverySocket == d)
            {
                try
                {
                    if (IsHost && SessionActive)
                    {
                        int count = ConnectedPeerCount + 1;
                        string msg = "RLAN_ROOM1|" + Sanitize(_roomName) + "|" + Sanitize(_localPlayerName) + "|" + count + "|" + MaxPlayers;
                        byte[] b = Encoding.UTF8.GetBytes(msg);
                        foreach (var ep in bcastTargets)
                        {
                            try { d.Send(b, b.Length, ep); } catch { }
                        }
                    }
                    else if (!SessionActive && string.IsNullOrEmpty(_clientConnectIp))
                    {
                        // Active discovery probe -> host replies unicast to sender endpoint (works even without multicast lock)
                        byte[] probe = Encoding.UTF8.GetBytes("RLAN_DISCOVER1");
                        foreach (var ep in bcastTargets)
                        {
                            try { d.Send(probe, probe.Length, ep); } catch { }
                        }
                    }
                }
                catch { }

                // Drain incoming discovery datagrams non-blocking via Available loop with small sleep
                var sw = System.Diagnostics.Stopwatch.StartNew();
                while (sw.ElapsedMilliseconds < 1200 && !_stopping)
                {
                    try
                    {
                        if (d.Available > 0)
                        {
                            IPEndPoint from = new IPEndPoint(IPAddress.Any, 0);
                            byte[] data = d.Receive(ref from);
                            HandleDiscoveryDatagram(d, data, from);
                        }
                    }
                    catch { break; }
                    Thread.Sleep(40);
                }
                tick++;
            }
        }

        private static void HandleDiscoveryDatagram(UdpClient d, byte[] data, IPEndPoint from)
        {
            if (data == null || data.Length == 0) return;
            string s = Encoding.UTF8.GetString(data);
            if (s == "RLAN_DISCOVER1")
            {
                if (IsHost && SessionActive)
                {
                    int count = ConnectedPeerCount + 1;
                    string reply = "RLAN_ROOM1|" + Sanitize(_roomName) + "|" + Sanitize(_localPlayerName) + "|" + count + "|" + MaxPlayers;
                    byte[] rb = Encoding.UTF8.GetBytes(reply);
                    try { d.Send(rb, rb.Length, from); } catch { }
                }
                return;
            }
            if (s.StartsWith("RLAN_ROOM1|"))
            {
                string[] parts = s.Split('|');
                if (parts.Length < 5) return;
                LanRoomInfo info = new LanRoomInfo();
                info.Name = parts[1];
                info.HostName = parts[2];
                info.Ip = from.Address.ToString();
                int.TryParse(parts[3], out info.Players);
                int.TryParse(parts[4], out info.MaxPlayers);
                info.LastSeenRealtime = UnityEngine.Time.realtimeSinceStartup;
                lock (_rooms) _rooms[info.Ip] = info;
            }
        }

        private static string Sanitize(string s)
        {
            if (string.IsNullOrEmpty(s)) return "Raft";
            return s.Replace("|", "/").Replace("\n", " ");
        }

        private static List<IPEndPoint> BuildBroadcastTargets()
        {
            List<IPEndPoint> list = new List<IPEndPoint>();
            list.Add(new IPEndPoint(IPAddress.Broadcast, DiscoveryPort)); // 255.255.255.255
            try
            {
                foreach (var nic in NetworkInterface.GetAllNetworkInterfaces())
                {
                    if (nic.OperationalStatus != OperationalStatus.Up) continue;
                    foreach (var ua in nic.GetIPProperties().UnicastAddresses)
                    {
                        if (ua.Address.AddressFamily != AddressFamily.InterNetwork) continue;
                        IPAddress mask = ua.IPv4Mask;
                        if (mask == null) continue;
                        byte[] ipB = ua.Address.GetAddressBytes();
                        byte[] mB = mask.GetAddressBytes();
                        byte[] br = new byte[4];
                        for (int i = 0; i < 4; i++) br[i] = (byte)(ipB[i] | (byte)(~mB[i]));
                        IPAddress subnetBcast = new IPAddress(br);
                        var ep = new IPEndPoint(subnetBcast, DiscoveryPort);
                        bool exists = false;
                        foreach (var e in list) if (e.Address.Equals(ep.Address)) { exists = true; break; }
                        if (!exists) list.Add(ep);
                    }
                }
            }
            catch { }
            return list;
        }

        // ---------------- Leave / Stop ----------------
        public static void LeaveSession()
        {
            lock (_stateLock)
            {
                // Try graceful BYE before closing sockets.
                lock (_peers)
                {
                    foreach (var p in _peers)
                    {
                        try { WriteTcpFrame(p, FrameBye, new byte[0]); } catch { }
                    }
                }
                StopGameSocketsOnly();
                SessionActive = false;
                IsHost = false;
            }
        }

        private static void StopGameSocketsOnly()
        {
            _stopping = true;
            try { if (_tcpListener != null) { _tcpListener.Stop(); _tcpListener = null; } } catch { }
            try { if (_udpGameSocket != null) { _udpGameSocket.Close(); _udpGameSocket = null; } } catch { }

            List<PeerConn> list;
            lock (_peers)
            {
                list = new List<PeerConn>(_peers);
                _peers.Clear();
                _peerById.Clear();
            }
            foreach (var p in list) p.Close();

            try { if (_discoverySocket != null) { _discoverySocket.Close(); _discoverySocket = null; } } catch { }

            lock (_extraThreads)
            {
                _extraThreads.Clear();
            }
            // Join accept & udp threads briefly so ports release before restart (avoid TIME_WAIT/Bind conflicts)
            try
            {
                if (_acceptThread != null && _acceptThread.IsAlive && _acceptThread != Thread.CurrentThread)
                    _acceptThread.Join(300);
            }
            catch { }
            try
            {
                if (_udpRecvThread != null && _udpRecvThread.IsAlive && _udpRecvThread != Thread.CurrentThread)
                    _udpRecvThread.Join(200);
            }
            catch { }
            _acceptThread = null;
            _udpRecvThread = null;
            _hostUdpRemote = null;
            _clientConnectIp = "";
            SessionActive = false;
            IsHost = false;

            // Drain stale events for game data from previous session
            LanEvent dummy;
            while (_events.TryDequeue(out dummy)) { }
        }

        public static void ShutdownAll()
        {
            LeaveSession();
        }

        // ---------------- Main-thread pump ----------------
        public static void PumpMainThread(IEventSink sink)
        {
            LanEvent ev;
            while (_events.TryDequeue(out ev))
            {
                try
                {
                    switch (ev.Kind)
                    {
                        case EvWelcome:
                            if (sink != null) sink.OnLanWelcome(ev.IdA, ev.IdB, ev.IntA, MaxPlayers);
                            break;
                        case EvPeerConnected:
                            if (sink != null) sink.OnLanPeerConnected(ev.IdA);
                            break;
                        case EvPeerDisconnected:
                            if (sink != null) sink.OnLanPeerDisconnected(ev.IdA);
                            break;
                        case EvData:
                            if (sink != null && ev.Bytes != null)
                            {
                                byte[] raw = DecompressPayload(ev.Bytes);
                                if (raw != null && raw.Length > 0)
                                    sink.OnLanData(ev.IdA, raw);
                            }
                            break;
                        case EvConnectFailed:
                            if (sink != null) sink.OnLanConnectFailed(ev.Text ?? "connect failed");
                            break;
                        case EvDisconnectedFromHost:
                            if (sink != null) sink.OnLanHostDisconnected();
                            break;
                    }
                }
                catch (Exception ex)
                {
                    UnityEngine.Debug.LogError("[LAN] Pump event error: " + ex);
                }
            }
        }

        private static byte[] DecompressPayload(byte[] comp)
        {
            try
            {
                for (int cap = 1024 * 1024; cap <= 32 * 1024 * 1024; cap *= 2)
                {
                    byte[] dst = new byte[cap];
                    int dlen = LZ4Unity.Decompress(comp, ref dst);
                    if (dlen > 0)
                    {
                        byte[] exact = new byte[dlen];
                        Buffer.BlockCopy(dst, 0, exact, 0, dlen);
                        return exact;
                    }
                }
                UnityEngine.Debug.LogWarning("[LAN] LZ4 decompress failed or exceeded 32MB cap");
            }
            catch (Exception e)
            {
                UnityEngine.Debug.LogError("[LAN] Decompress exception: " + e.Message);
            }
            return null;
        }
    }
}

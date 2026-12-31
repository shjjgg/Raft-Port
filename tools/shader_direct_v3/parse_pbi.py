import struct

MAGIC = b'\xba\x75\n\x0c'

def rstr(b, p, allow_empty=False):
    if p + 4 > len(b):
        raise ValueError('eof str')
    L = struct.unpack_from('<i', b, p)[0]
    lo = 0 if allow_empty else 1
    if not (lo <= L <= 128 and p + 4 + L <= len(b)):
        raise ValueError('bad L %d at %d' % (L, p))
    raw = b[p+4:p+4+L]
    s = raw.decode('ascii') if L else ''
    if s and not all(32 <= ord(c) < 127 for c in s):
        raise ValueError('non ascii')
    return s, (p + 4 + L + 3) & ~3

def read_params(b, p, cnt, bsize):
    out = []
    for _ in range(cnt):
        vn, p = rstr(b, p)
        vals = struct.unpack_from('<6i', b, p)
        p += 24
        rows, cols, asz, off = vals[1], vals[2], vals[3], vals[5]
        if not (0 <= off < bsize and off % 4 == 0 and 1 <= rows <= 4 and 1 <= cols <= 4):
            raise ValueError('bad param fields')
        # effective byte span
        if rows > 1:
            # matrix: stride 64 bytes per array element (or cols registers)
            nbytes = 64 * max(1, asz)
        else:
            nbytes = 4 * cols * max(1, asz)
        if off + nbytes > bsize + 16:
            nbytes = 4 * cols
        out.append({'name': vn, 'off': off, 'rows': rows, 'cols': cols, 'asz': max(1, asz), 'bytes': nbytes, 'raw': list(vals)})
    return out, p

def parse_cbuffer(b, p):
    name, p = rstr(b, p)
    bsize, c1 = struct.unpack_from('<ii', b, p)
    p += 8
    if not (16 <= bsize <= 65536 and bsize % 16 == 0 and 0 <= c1 <= 1024):
        raise ValueError('bad cb size/c1')
    p1, p = read_params(b, p, c1, bsize)
    if p + 4 > len(b):
        raise ValueError('eof c2')
    c2 = struct.unpack_from('<i', b, p)[0]
    p += 4
    if not (0 <= c2 <= 1024):
        raise ValueError('bad c2')
    p2, p = read_params(b, p, c2, bsize)
    params = p1 + p2
    return {'name': name, 'byteSize': bsize, 'params': params}, p

def parse_pbi(b):
    if b[:4] != MAGIC:
        raise ValueError('not pbi magic')
    n = struct.unpack_from('<i', b, 4)[0]
    # try ncb = n - 1 then n
    for ncb in (n - 1, n):
        if not (0 <= ncb <= 64):
            continue
        try:
            p = 24
            cbs = []
            for _ in range(ncb):
                cb, p = parse_cbuffer(b, p)
                cbs.append(cb)
            # tail: sections of (count + records). Collect binding records (cbSlot bindings)
            # Direct bindings section (count + records of [name + 3 ints]) first:
            binds = []
            for bfield in (3, 2, 4):
                try:
                    q = p
                    bc = struct.unpack_from('<i', b, q)[0]
                    if not (0 <= bc <= 64):
                        continue
                    q += 4
                    bb = []
                    for _ in range(bc):
                        nm, q = rstr(b, q, allow_empty=True)
                        vals = struct.unpack_from('<%di' % bfield, b, q)
                        q += 4 * bfield
                        bb.append((nm, list(vals)))
                    if q == len(b):
                        return cbs, bb, bfield
                except Exception:
                    pass
            # general DFS over sections with 3/4/5 ints or texture records
            sec = dfs_tail(b, p)
            if sec is not None:
                return cbs, sec, 0
        except Exception:
            continue
    raise ValueError('exact parse failed len=%d' % len(b))

def dfs_tail(b, pos):
    if pos == len(b):
        return []
    if pos + 4 > len(b):
        return None
    cnt = struct.unpack_from('<i', b, pos)[0]
    if not (0 <= cnt <= 256):
        return None
    # try different fixed per-record layouts and record shapes
    for rlen in (3, 4, 2, 5, 6):
        q = pos + 4
        recs = []
        ok = True
        for _ in range(cnt):
            try:
                nm, q2 = rstr(b, q, allow_empty=False)
            except Exception:
                ok = False; break
            if q2 + 4 * rlen > len(b):
                ok = False; break
            vals = struct.unpack('<%di' % rlen, b[q2:q2 + 4*rlen])
            q2 += 4 * rlen
            q = q2
            recs.append((nm, vals))
        if ok:
            sub = dfs_tail(b, q)
            if sub is not None:
                out = []
                for nm, v in recs:
                    # pick candidate cb slot int (0..15) - for 3-int (1, slot, 0) slot at index 1
                    slot = None
                    if len(v) == 3 and 0 <= v[1] < 16:
                        slot = v[1]
                    elif len(v) == 4 and 0 <= v[1] < 16:
                        slot = None  # texture record, not cb binding
                    if slot is not None and nm and not nm.startswith('_Main') and slot is not None:
                        out.append((nm, slot, list(v)))
                return out + sub
    # also handle count=0 bare word (4-byte zero section count)
    if cnt == 0:
        return dfs_tail(b, pos + 4) if False else dfs_tail(b, pos + 4)
    return None

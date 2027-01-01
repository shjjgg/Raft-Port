#!/usr/bin/env python3
"""Small parallel ZIP writer for APK/OBB assembly.

- Raw entries (DEFLATED/STORED) from an existing zip are copied without recompression.
- STORED entries can be deflate-compressed in parallel worker threads (zlib releases GIL).
"""
import os
import queue
import struct
import threading
import zlib

CHUNK = 4 * 1024 * 1024
DOS_DATE = ((2024 - 1980) << 9) | (1 << 5) | 1
DOS_TIME = 0


def _dos_time_date():
    return DOS_TIME, DOS_DATE


def local_data_offset(zf, info):
    """Return (data_offset, method, crc, csize, usize, ext_attr, flags) for raw copy."""
    fp = zf.fp
    pos = fp.tell()
    try:
        fp.seek(info.header_offset)
        hdr = fp.read(30)
    finally:
        fp.seek(pos)
    if len(hdr) != 30:
        raise RuntimeError("truncated local header: " + info.filename)
    (sig, ver, flag, method, mt, md, crc, csize, usize, nlen, elen) = struct.unpack("<IHHHHHIIIHH", hdr)
    if sig != 0x04034B50:
        raise RuntimeError("bad local header sig for " + info.filename)
    data_off = info.header_offset + 30 + nlen + elen
    return data_off, method, info.CRC, info.compress_size, info.file_size, info.external_attr, (info.flag_bits & 0x800)


def _name_bytes(name, flag):
    nb = name.encode("utf-8")
    if any(ord(c) > 127 for c in name):
        flag |= 0x800
    else:
        flag &= ~0x800
    return nb, flag


class Writer:
    def __init__(self, path):
        self.path = path
        self.f = open(path, "wb")
        self.central = []
        self.pos = 0
        self.count = 0

    def _write(self, b):
        self.f.write(b)
        self.pos += len(b)

    def _header(self, nb, method, flag, crc, csize, usize):
        if csize > 0xFFFFFFFF or usize > 0xFFFFFFFF:
            raise RuntimeError(f"entry exceeds ZIP32 size limit: {nb!r} csize={csize} usize={usize}")
        flag &= ~0x08  # no data descriptor
        mt, md = _dos_time_date()
        hdr = struct.pack(
            "<IHHHHHIIIHH",
            0x04034B50, 20, flag, method, mt, md, crc & 0xFFFFFFFF, csize, usize, len(nb), 0,
        )
        self._write(hdr)
        self._write(nb)

    def _central_record(self, nb, method, flag, crc, csize, usize, ext_attr, offset):
        if offset > 0xFFFFFFFF:
            raise RuntimeError(f"local header offset exceeds ZIP32 limit: {nb!r} offset={offset}")
        flag &= ~0x08
        mt, md = _dos_time_date()
        rec = struct.pack(
            "<IHHHHHHIIIHHHHHII",
            0x02014B50, 0x0314, 20, flag, method, mt, md,
            crc & 0xFFFFFFFF, csize, usize, len(nb), 0, 0, 0, 0,
            ext_attr & 0xFFFFFFFF, offset,
        )
        self.central.append(rec + nb)

    def add_raw(self, src_fd, src_path, offset, csize, usize, crc, method, name, ext_attr=0):
        nb, flag = _name_bytes(name, 0)
        local_off = self.pos
        self._header(nb, method, flag, crc, csize, usize)
        remain = csize
        cur = offset
        while remain > 0:
            b = os.pread(src_fd, min(CHUNK, remain), cur)
            if not b:
                raise RuntimeError(f"unexpected EOF reading {name} from {src_path}")
            self._write(b)
            cur += len(b)
            remain -= len(b)
        self._central_record(nb, method, flag, crc, csize, usize, ext_attr, local_off)
        self.count += 1

    def add_deflated(self, name, crc, usize, comp, ext_attr=0):
        nb, flag = _name_bytes(name, 0)
        flag |= 0x800 if any(ord(c) > 127 for c in name) else 0
        local_off = self.pos
        self._header(nb, 8, flag, crc, len(comp), usize)
        self._write(comp)
        self._central_record(nb, 8, flag, crc, len(comp), usize, ext_attr if ext_attr else (0o100644 << 16), local_off)
        self.count += 1

    def add_stream(self, name, src, usize, crc, method=0, ext_attr=0):
        """Write one entry from an already-open binary stream (usually zip entry)."""
        nb, flag = _name_bytes(name, 0)
        local_off = self.pos
        self._header(nb, method, flag, crc, usize, usize if method == 0 else 0)
        # NOTE: for method=8 caller must supply compressed payload via add_deflated;
        # this helper is for STORED entries only (method=0).
        if method != 0:
            raise ValueError("add_stream only supports STORED (method=0)")
        remain = usize
        seen = 0
        while remain > 0:
            b = src.read(min(CHUNK, remain))
            if not b:
                raise RuntimeError(f"unexpected EOF in stream for {name}: got {seen}/{usize}")
            self._write(b)
            seen += len(b)
            remain -= len(b)
        if seen != usize:
            raise RuntimeError(f"size mismatch for {name}: {seen}!={usize}")
        self._central_record(nb, method, flag, crc, usize, usize, ext_attr, local_off)
        self.count += 1

    def add_bytes(self, name, data, ext_attr=0):
        crc = zlib.crc32(data) & 0xFFFFFFFF
        nb, flag = _name_bytes(name, 0)
        local_off = self.pos
        self._header(nb, 0, flag, crc, len(data), len(data))
        self._write(data)
        self._central_record(nb, 0, flag, crc, len(data), len(data), ext_attr if ext_attr else (0o100644 << 16), local_off)
        self.count += 1

    def close(self):
        if self.count > 0xFFFF:
            raise RuntimeError(f"ZIP32 entry limit exceeded: {self.count}")
        cdir_off = self.pos
        for rec in self.central:
            self._write(rec)
        cdir_size = self.pos - cdir_off
        if cdir_off > 0xFFFFFFFF or cdir_size > 0xFFFFFFFF:
            raise RuntimeError(f"ZIP32 limit exceeded: cdir_off={cdir_off} cdir_size={cdir_size}")
        eocd = struct.pack(
            "<IHHHHIIH",
            0x06054B50, 0, 0, self.count, self.count, cdir_size, cdir_off, 0,
        )
        self._write(eocd)
        self.f.close()


def _compress_one(fd, offset, size, level, name):
    co = zlib.compressobj(level, zlib.DEFLATED, -15)
    crc = 0
    out = []
    remain = size
    cur = offset
    while remain > 0:
        b = os.pread(fd, min(CHUNK, remain), cur)
        if not b:
            raise RuntimeError("unexpected EOF compressing " + name)
        crc = zlib.crc32(b, crc)
        out.append(co.compress(b))
        cur += len(b)
        remain -= len(b)
    out.append(co.flush())
    return crc & 0xFFFFFFFF, size, b"".join(out)


def compress_entries_parallel(fd, entries, level=6, workers=4, max_batch_bytes=96 * 1024 * 1024, max_batch_count=64):
    """Yield (name, crc, usize, compressed_bytes, ext_attr) in input order.

    entries: list of dict(name, offset, size, ext_attr)
    Bounded batches keep peak memory low while using worker threads.
    """
    batch = []
    batch_bytes = 0
    with_workers = max(1, workers)

    def flush(batch):
        if not batch:
            return []
        results = [None] * len(batch)
        q = queue.Queue()
        for i, e in enumerate(batch):
            q.put((i, e))
        stop = object()

        def worker():
            while True:
                item = q.get()
                if item is stop:
                    return
                i, e = item
                crc, usize, comp = _compress_one(fd, e["offset"], e["size"], level, e["name"])
                results[i] = (e["name"], crc, usize, comp, e.get("ext_attr", 0))

        ths = [threading.Thread(target=worker, daemon=True) for _ in range(min(with_workers, len(batch)))]
        for t in ths:
            t.start()
        for _ in ths:
            q.put(stop)
        for t in ths:
            t.join()
        return results

    for e in entries:
        batch.append(e)
        batch_bytes += e["size"]
        if len(batch) >= max_batch_count or batch_bytes >= max_batch_bytes:
            for r in flush(batch):
                yield r
            batch = []
            batch_bytes = 0
    for r in flush(batch):
        yield r

using System;
using System.Runtime.InteropServices;
using Unity.Collections;

// RaftPort: Android 无 lz4unity 原生库（PC x86_64 dll），这里用纯托管 LZ4 block 编解码实现同一套 API。
// 算法与 lz4unity.dll 使用的标准 LZ4 block 格式一致（token + literals + 2字节LE offset + match）。
public class LZ4Unity
{
	public class API
	{
		public static int LZ4Unity_Compress(IntPtr src, IntPtr dst, int srcSize, int dstCapacity)
		{
			return LZ4Unity.Compress(src, dst, srcSize, dstCapacity);
		}

		public static int LZ4Unity_Decompress(IntPtr src, IntPtr dst, int compressedSize, int dstCapacity)
		{
			return LZ4Unity.Decompress(src, dst, compressedSize, dstCapacity);
		}

		public static int LZ4Unity_CompressBound(int inputSize)
		{
			return LZ4Unity.CompressBound(inputSize);
		}
	}

	public static NativeArray<byte> CompressedBuffer = new NativeArray<byte>(10485760, Allocator.Persistent, NativeArrayOptions.UninitializedMemory);

	public static NativeArray<byte> DecompressedBuffer = new NativeArray<byte>(10485760, Allocator.Persistent, NativeArrayOptions.UninitializedMemory);

	public static int Compress(IntPtr src, IntPtr dst, int srcSize, int dstCapacity)
	{
		return ManagedCompress(src, dst, srcSize, dstCapacity);
	}

	public static int Decompress(IntPtr src, IntPtr dst, int compressedSize, int dstCapacity)
	{
		return ManagedDecompress(src, dst, compressedSize, dstCapacity);
	}

	public static int Compress(byte[] src, ref byte[] dst)
	{
		if (src != null && src.Length != 0 && dst != null && dst.Length != 0)
		{
			GCHandle gCHandle = GCHandle.Alloc(src, GCHandleType.Pinned);
			GCHandle gCHandle2 = GCHandle.Alloc(dst, GCHandleType.Pinned);
			int result = Compress(gCHandle.AddrOfPinnedObject(), gCHandle2.AddrOfPinnedObject(), src.Length, dst.Length);
			gCHandle.Free();
			gCHandle2.Free();
			return result;
		}
		return 0;
	}

	public static int Decompress(byte[] src, ref byte[] dst)
	{
		if (src != null && src.Length != 0 && dst != null && dst.Length != 0)
		{
			GCHandle gCHandle = GCHandle.Alloc(src, GCHandleType.Pinned);
			GCHandle gCHandle2 = GCHandle.Alloc(dst, GCHandleType.Pinned);
			int result = Decompress(gCHandle.AddrOfPinnedObject(), gCHandle2.AddrOfPinnedObject(), src.Length, dst.Length);
			gCHandle.Free();
			gCHandle2.Free();
			return result;
		}
		return 0;
	}

	public static int Decompress(byte[] src, IntPtr dst, int dstCapacity)
	{
		if (src != null && src.Length != 0)
		{
			GCHandle gCHandle = GCHandle.Alloc(src, GCHandleType.Pinned);
			int result = Decompress(gCHandle.AddrOfPinnedObject(), dst, src.Length, dstCapacity);
			gCHandle.Free();
			return result;
		}
		return 0;
	}

	public static int CompressBound(int inputSize)
	{
		if (inputSize < 0)
		{
			return 0;
		}
		return inputSize + inputSize / 255 + 16;
	}

	private const int MinMatch = 4;
	private const int MfLimit = 12;
	private const int LastLiterals = 5;
	private const int HashLog = 12;
	private const int HashTableSize = 1 << HashLog;
	private const uint HashMul = 2654435761u;

	private static unsafe int Hash(byte* p)
	{
		uint v = (uint)p[0] | ((uint)p[1] << 8) | ((uint)p[2] << 16) | ((uint)p[3] << 24);
		return (int)((v * HashMul) >> (32 - HashLog));
	}

	private static unsafe int ManagedCompress(IntPtr srcPtr, IntPtr dstPtr, int srcSize, int dstCapacity)
	{
		if (srcSize <= 0 || dstCapacity <= 0)
		{
			return 0;
		}
		byte* src = (byte*)srcPtr;
		byte* dst = (byte*)dstPtr;
		if (src == null || dst == null)
		{
			return 0;
		}

		int ip = 0;
		int anchor = 0;
		int op = 0;
		int mfLimit = srcSize - MfLimit;
		int matchLimit = srcSize - LastLiterals;

		if (srcSize >= MfLimit + 1)
		{
			int* hashTable = stackalloc int[HashTableSize];
			for (int i = 0; i < HashTableSize; i++)
			{
				hashTable[i] = 0;
			}

			hashTable[Hash(src + ip)] = ip + 1;
			ip++;

			while (ip < mfLimit)
			{
				int h = Hash(src + ip);
				int refPos = hashTable[h] - 1;
				hashTable[h] = ip + 1;
				if (refPos < 0 || ip - refPos > 65535 || refPos + MinMatch > srcSize || src[refPos] != src[ip] || src[refPos + 1] != src[ip + 1] || src[refPos + 2] != src[ip + 2] || src[refPos + 3] != src[ip + 3])
				{
					ip++;
					continue;
				}

				int matchLen = MinMatch;
				while (ip + matchLen < matchLimit && src[refPos + matchLen] == src[ip + matchLen])
				{
					matchLen++;
				}

				int litLen = ip - anchor;
				if (op + 1 + 8 + litLen + 2 + 8 > dstCapacity)
				{
					return 0;
				}
				int tokenIdx = op++;
				int litCode = litLen >= 15 ? 15 : litLen;
				dst[tokenIdx] = (byte)(litCode << 4);
				if (litLen >= 15)
				{
					int rem = litLen - 15;
					while (rem >= 255)
					{
						dst[op++] = 255;
						rem -= 255;
					}
					dst[op++] = (byte)rem;
				}
				if (litLen > 0)
				{
					for (int i = 0; i < litLen; i++)
					{
						dst[op + i] = src[anchor + i];
					}
					op += litLen;
				}

				int offset = ip - refPos;
				dst[op++] = (byte)(offset & 0xff);
				dst[op++] = (byte)((offset >> 8) & 0xff);

				int ml = matchLen - MinMatch;
				int mlCode = ml >= 15 ? 15 : ml;
				dst[tokenIdx] |= (byte)mlCode;
				if (ml >= 15)
				{
					int rem = ml - 15;
					while (rem >= 255)
					{
						dst[op++] = 255;
						rem -= 255;
					}
					dst[op++] = (byte)rem;
				}

				ip += matchLen;
				anchor = ip;

				if (ip >= mfLimit)
				{
					break;
				}
				// 给 ip-2 建索引
				hashTable[Hash(src + ip - 2)] = ip - 1;
			}
		}

		// 末尾字面量
		int lastLit = srcSize - anchor;
		if (op + 1 + lastLit + lastLit / 255 + 1 > dstCapacity)
		{
			return 0;
		}
		int lastToken = op++;
		int lastCode = lastLit >= 15 ? 15 : lastLit;
		dst[lastToken] = (byte)(lastCode << 4);
		if (lastLit >= 15)
		{
			int rem = lastLit - 15;
			while (rem >= 255)
			{
				dst[op++] = 255;
				rem -= 255;
			}
			dst[op++] = (byte)rem;
		}
		for (int i = 0; i < lastLit; i++)
		{
			dst[op + i] = src[anchor + i];
		}
		op += lastLit;
		return op;
	}

	private static unsafe int ManagedDecompress(IntPtr srcPtr, IntPtr dstPtr, int compressedSize, int dstCapacity)
	{
		if (compressedSize <= 0 || dstCapacity <= 0)
		{
			return 0;
		}
		byte* src = (byte*)srcPtr;
		byte* dst = (byte*)dstPtr;
		if (src == null || dst == null)
		{
			return 0;
		}
		int ip = 0;
		int op = 0;
		while (ip < compressedSize)
		{
			int token = src[ip++];
			int litLen = token >> 4;
			if (litLen == 15)
			{
				int b;
				do
				{
					if (ip >= compressedSize)
					{
						return 0;
					}
					b = src[ip++];
					litLen += b;
				}
				while (b == 255);
			}
			if (ip + litLen > compressedSize || op + litLen > dstCapacity)
			{
				return 0;
			}
			for (int i = 0; i < litLen; i++)
			{
				dst[op + i] = src[ip + i];
			}
			ip += litLen;
			op += litLen;
			if (ip >= compressedSize)
			{
				break;
			}
			if (ip + 2 > compressedSize)
			{
				return 0;
			}
			int offset = src[ip] | (src[ip + 1] << 8);
			ip += 2;
			if (offset == 0 || offset > op)
			{
				return 0;
			}
			int matchLen = (token & 15) + MinMatch;
			if ((token & 15) == 15)
			{
				int b;
				do
				{
					if (ip >= compressedSize)
					{
						return 0;
					}
					b = src[ip++];
					matchLen += b;
				}
				while (b == 255);
			}
			if (op + matchLen > dstCapacity)
			{
				return 0;
			}
			int srcPos = op - offset;
			for (int i = 0; i < matchLen; i++)
			{
				dst[op + i] = dst[srcPos + i];
			}
			op += matchLen;
		}
		return op;
	}
}
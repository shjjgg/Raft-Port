/// <summary>
/// 纯托管 LZ4 block 实现（替换 lz4unity.dll，Android 无原生库可用）。
///
/// 兼容性目标：输出/接受 **LZ4 block format**（非 frame、非 HC），
/// 与参考实现 lz4_compress_default / lz4_decompress_safe 语义一致：
///   Compress 成功返回压缩字节数，失败返回 0；
///   Decompress 成功返回解压字节数，失败返回负数。
/// 编码策略为参考实现的贪心 4 字节匹配 + 4096 桶哈希表，编码结果不保证逐字节相同
/// （LZ4 解码器对任何合法编码都接受，存档互通只要求格式合规）。
/// </summary>
public static class LZ4Block
{
	private const int MINMATCH = 4;
	private const int MFLIMIT = 12;
	private const int LASTLITERALS = 5;
	private const int ML_BITS = 4;
	private const int ML_MASK = (1 << ML_BITS) - 1; // 15
	private const int RUN_MASK = ML_MASK;
	private const int LZ4_MINLENGTH = MFLIMIT + 1;
	private const int HASH_LOG = 12;
	private const int HASH_SIZE = 1 << HASH_LOG;
	private const int MAX_DISTANCE = 65535;

	private static int Hash(int sequence)
	{
		return (int)(((uint)sequence * 2654435761u) >> (32 - HASH_LOG));
	}

	private static int ReadInt(byte[] b, int p)
	{
		return b[p] | (b[p + 1] << 8) | (b[p + 2] << 16) | (b[p + 3] << 24);
	}

	/// <summary>LZ4_COMPRESSBOUND：srcSize + srcSize/255 + 16</summary>
	public static int CompressBound(int inputSize)
	{
		if (inputSize < 0) return 0;
		return inputSize + (inputSize / 255) + 16;
	}

	public static int Compress(byte[] src, int srcOff, int srcLen, byte[] dst, int dstOff, int dstCapacity)
	{
		if (src == null || dst == null || srcLen < 0 || dstCapacity <= 0) return 0;
		if (srcOff < 0 || dstOff < 0 || srcOff + srcLen > src.Length || dstOff + dstCapacity > dst.Length) return 0;

		int iend = srcOff + srcLen;
		int op = dstOff;
		int oend = dstOff + dstCapacity;
		int anchor = srcOff;
		int ip = srcOff;
		int mflimit = iend - MFLIMIT;
		int matchlimit = iend - LASTLITERALS;
		int[] table = new int[HASH_SIZE];

		if (srcLen >= LZ4_MINLENGTH && mflimit > ip)
		{
			while (ip < mflimit)
			{
				int h = Hash(ReadInt(src, ip));
				int candidate = table[h];
				table[h] = ip;

				int offset = ip - candidate;
				if (candidate >= srcOff && offset > 0 && offset <= MAX_DISTANCE &&
					ReadInt(src, candidate) == ReadInt(src, ip))
				{
					// 向前扩展匹配
					int matchLen = MINMATCH;
					while (ip + matchLen < matchlimit && src[candidate + matchLen] == src[ip + matchLen])
						matchLen++;

					int literals = ip - anchor;
					if (op + 1 + literals + 2 + 1 > oend) return 0;

					int tokenPos = op++;
					dst[tokenPos] = (byte)(System.Math.Min(literals, RUN_MASK) << ML_BITS);
					if (literals >= RUN_MASK)
					{
						int rest = literals - RUN_MASK;
						while (rest >= 255) { dst[op++] = 255; rest -= 255; }
						dst[op++] = (byte)rest;
					}
					System.Array.Copy(src, anchor, dst, op, literals);
					op += literals;

					dst[op++] = (byte)(offset & 0xFF);
					dst[op++] = (byte)((offset >> 8) & 0xFF);

					int mlCode = matchLen - MINMATCH;
					if (mlCode >= ML_MASK)
					{
						dst[tokenPos] |= (byte)ML_MASK;
						int rest = mlCode - ML_MASK;
						while (rest >= 255) { dst[op++] = 255; rest -= 255; }
						dst[op++] = (byte)rest;
					}
					else
					{
						dst[tokenPos] |= (byte)mlCode;
					}

					ip += matchLen;
					anchor = ip;
					if (ip >= mflimit) break;

					// 参考实现会补插 ip-2 位置，提升压缩率（对格式无影响）
					if (ip - 2 >= srcOff)
						table[Hash(ReadInt(src, ip - 2))] = ip - 2;
				}
				else
				{
					ip++;
				}
			}
		}

		// 尾部字面量（不含 match）
		int lastLiterals = iend - anchor;
		if (op + 1 + lastLiterals + (lastLiterals >= RUN_MASK ? (lastLiterals - RUN_MASK) / 255 + 1 : 0) > oend)
			return 0;
		int lastToken = op++;
		dst[lastToken] = (byte)(System.Math.Min(lastLiterals, RUN_MASK) << ML_BITS);
		if (lastLiterals >= RUN_MASK)
		{
			int rest = lastLiterals - RUN_MASK;
			while (rest >= 255) { dst[op++] = 255; rest -= 255; }
			dst[op++] = (byte)rest;
		}
		System.Array.Copy(src, anchor, dst, op, lastLiterals);
		op += lastLiterals;

		return op - dstOff;
	}

	public static int Decompress(byte[] src, int srcOff, int compressedSize, byte[] dst, int dstOff, int dstCapacity)
	{
		if (src == null || dst == null || compressedSize <= 0) return -1;
		if (srcOff < 0 || dstOff < 0 || srcOff + compressedSize > src.Length || dstOff + dstCapacity > dst.Length) return -1;

		int ip = srcOff;
		int iend = srcOff + compressedSize;
		int op = dstOff;
		int oend = dstOff + dstCapacity;
		int dstBase = dstOff;

		while (true)
		{
			if (ip >= iend) return -1;
			int token = src[ip++];

			// 字面量
			int litLen = token >> ML_BITS;
			if (litLen == RUN_MASK)
			{
				int b;
				do
				{
					if (ip >= iend) return -1;
					b = src[ip++];
					litLen += b;
				} while (b == 255);
			}
			if (ip + litLen > iend) return -1;
			if (op + litLen > oend) return -1;
			System.Array.Copy(src, ip, dst, op, litLen);
			ip += litLen;
			op += litLen;

			if (ip == iend) break; // 正常结束
			if (ip + 2 > iend) return -1;

			int offset = src[ip] | (src[ip + 1] << 8);
			ip += 2;
			if (offset == 0 || offset > op - dstBase) return -1;

			int matchLen = token & ML_MASK;
			if (matchLen == ML_MASK)
			{
				int b;
				do
				{
					if (ip >= iend) return -1;
					b = src[ip++];
					matchLen += b;
				} while (b == 255);
			}
			matchLen += MINMATCH;
			if (op + matchLen > oend) return -1;

			int matchPos = op - offset;
			for (int i = 0; i < matchLen; i++) dst[op + i] = dst[matchPos + i]; // 允许重叠
			op += matchLen;
		}

		return op - dstBase;
	}
}

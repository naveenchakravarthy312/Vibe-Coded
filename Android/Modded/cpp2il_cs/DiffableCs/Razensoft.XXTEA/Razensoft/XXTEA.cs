namespace Razensoft;

public sealed class XXTEA
{
	[NotNull]
	private readonly UInt32[] _key; //Field offset: 0x10

	[NotNull]
	private static UTF8Encoding UTF8NoBom
	{
		private get { } //Length: 92
	}

	public XXTEA(string key) { }

	public XXTEA(Byte[] key) { }

	[NotNull]
	public Byte[] Decrypt(Byte[] data) { }

	[NotNull]
	private static Byte[] Decrypt(Byte[] data, UInt32[] key) { }

	[NotNull]
	public static Byte[] Decrypt(Byte[] data, string key) { }

	[NotNull]
	public static Byte[] Decrypt(Byte[] data, Byte[] key) { }

	[NotNull]
	private static UInt32[] Decrypt(UInt32[] v, UInt32[] k) { }

	[NotNull]
	public static string DecryptString(Byte[] data, string key) { }

	[NotNull]
	public static string DecryptString(Byte[] data, Byte[] key) { }

	[NotNull]
	public string DecryptString(Byte[] data) { }

	[NotNull]
	private static Byte[] Encrypt(Byte[] data, UInt32[] key) { }

	[NotNull]
	public static Byte[] Encrypt(Byte[] data, Byte[] key) { }

	[NotNull]
	public static Byte[] Encrypt(string data, string key) { }

	[NotNull]
	public static Byte[] Encrypt(Byte[] data, string key) { }

	[NotNull]
	public static Byte[] Encrypt(string data, Byte[] key) { }

	[NotNull]
	public Byte[] Encrypt(Byte[] data) { }

	[NotNull]
	public Byte[] Encrypt(string data) { }

	[NotNull]
	private static UInt32[] Encrypt(UInt32[] v, UInt32[] k) { }

	[NotNull]
	private static UInt32[] FixKey(string key) { }

	[NotNull]
	private static UInt32[] FixKey(Byte[] key) { }

	private static UTF8Encoding get_UTF8NoBom() { }

	private static uint MX(uint sum, uint y, uint z, int p, uint e, UInt32[] k) { }

	[NotNull]
	private static Byte[] ToByteArray(UInt32[] data, bool includeLength) { }

	[NotNull]
	private static UInt32[] ToUInt32Array(Byte[] data, bool includeLength) { }

}


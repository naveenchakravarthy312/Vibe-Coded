namespace System.Security.Cryptography;

public class Rfc2898DeriveBytes : DeriveBytes
{
	private readonly Byte[] _password; //Field offset: 0x10
	private Byte[] _salt; //Field offset: 0x18
	private uint _iterations; //Field offset: 0x20
	private HMAC _hmac; //Field offset: 0x28
	private int _blockSize; //Field offset: 0x30
	private Byte[] _buffer; //Field offset: 0x38
	private uint _block; //Field offset: 0x40
	private int _startIndex; //Field offset: 0x44
	private int _endIndex; //Field offset: 0x48
	[CompilerGenerated]
	private readonly HashAlgorithmName <HashAlgorithm>k__BackingField; //Field offset: 0x50

	public HashAlgorithmName HashAlgorithm
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public Rfc2898DeriveBytes(Byte[] password, Byte[] salt, int iterations, HashAlgorithmName hashAlgorithm) { }

	public Rfc2898DeriveBytes(string password, Byte[] salt, int iterations) { }

	public Rfc2898DeriveBytes(string password, Byte[] salt, int iterations, HashAlgorithmName hashAlgorithm) { }

	protected virtual void Dispose(bool disposing) { }

	private Byte[] Func() { }

	[CompilerGenerated]
	public HashAlgorithmName get_HashAlgorithm() { }

	public virtual Byte[] GetBytes(int cb) { }

	private void Initialize() { }

	private HMAC OpenHmac() { }

}


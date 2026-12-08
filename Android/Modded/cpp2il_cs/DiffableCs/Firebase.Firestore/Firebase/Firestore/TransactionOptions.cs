namespace Firebase.Firestore;

public sealed class TransactionOptions
{
	private readonly ReaderWriterLock _proxyLock; //Field offset: 0x10
	private TransactionOptionsProxy _proxy; //Field offset: 0x18

	public int MaxAttempts
	{
		 get { } //Length: 204
		 set { } //Length: 196
	}

	internal TransactionOptionsProxy Proxy
	{
		internal get { } //Length: 244
	}

	public TransactionOptions() { }

	public int get_MaxAttempts() { }

	internal TransactionOptionsProxy get_Proxy() { }

	public void set_MaxAttempts(int value) { }

	public virtual string ToString() { }

}


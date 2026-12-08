namespace Firebase.Firestore;

public sealed class FirebaseFirestoreSettings
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass11_0
	{
		public FirebaseFirestoreSettings <>4__this; //Field offset: 0x10
		public string value; //Field offset: 0x18

		public <>c__DisplayClass11_0() { }

		internal void <set_Host>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass14_0
	{
		public FirebaseFirestoreSettings <>4__this; //Field offset: 0x10
		public bool value; //Field offset: 0x18

		public <>c__DisplayClass14_0() { }

		internal void <set_SslEnabled>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass17_0
	{
		public FirebaseFirestoreSettings <>4__this; //Field offset: 0x10
		public bool value; //Field offset: 0x18

		public <>c__DisplayClass17_0() { }

		internal void <set_PersistenceEnabled>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass20_0
	{
		public FirebaseFirestoreSettings <>4__this; //Field offset: 0x10
		public long value; //Field offset: 0x18

		public <>c__DisplayClass20_0() { }

		internal void <set_CacheSizeBytes>b__0() { }

	}

	public static readonly long CacheSizeUnlimited; //Field offset: 0x0
	private readonly ReaderWriterLock _lock; //Field offset: 0x10
	private FirestoreProxy _firestoreProxy; //Field offset: 0x18
	private string _host; //Field offset: 0x20
	private bool _sslEnabled; //Field offset: 0x28
	private bool _persistenceEnabled; //Field offset: 0x29
	private long _cacheSizeBytes; //Field offset: 0x30

	public long CacheSizeBytes
	{
		 get { } //Length: 152
		 set { } //Length: 200
	}

	public string Host
	{
		 get { } //Length: 152
		 set { } //Length: 260
	}

	public bool PersistenceEnabled
	{
		 get { } //Length: 152
		 set { } //Length: 204
	}

	public bool SslEnabled
	{
		 get { } //Length: 152
		 set { } //Length: 204
	}

	private static FirebaseFirestoreSettings() { }

	internal FirebaseFirestoreSettings(FirestoreProxy firestoreProxy) { }

	[CompilerGenerated]
	private long <get_CacheSizeBytes>b__19_0() { }

	[CompilerGenerated]
	private string <get_Host>b__10_0() { }

	[CompilerGenerated]
	private bool <get_PersistenceEnabled>b__16_0() { }

	[CompilerGenerated]
	private bool <get_SslEnabled>b__13_0() { }

	internal void Dispose() { }

	internal void EnsureAppliedToFirestoreProxy() { }

	public long get_CacheSizeBytes() { }

	public string get_Host() { }

	public bool get_PersistenceEnabled() { }

	public bool get_SslEnabled() { }

	public void set_CacheSizeBytes(long value) { }

	public void set_Host(string value) { }

	public void set_PersistenceEnabled(bool value) { }

	public void set_SslEnabled(bool value) { }

	public virtual string ToString() { }

	private T WithReadLock(Func<T> func) { }

	private void WithWriteLock(Action action) { }

}


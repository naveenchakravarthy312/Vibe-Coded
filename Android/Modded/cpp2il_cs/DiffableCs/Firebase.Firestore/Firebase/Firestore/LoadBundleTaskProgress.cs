namespace Firebase.Firestore;

public sealed class LoadBundleTaskProgress : EventArgs
{
	internal enum LoadBundleTaskState
	{
		Error = 0,
		InProgress = 1,
		Success = 2,
	}

	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private int <DocumentsLoaded>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private int <TotalDocuments>k__BackingField; //Field offset: 0x14
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private long <BytesLoaded>k__BackingField; //Field offset: 0x18
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private long <TotalBytes>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private LoadBundleTaskState <State>k__BackingField; //Field offset: 0x28

	public private long BytesLoaded
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private int DocumentsLoaded
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private LoadBundleTaskState State
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private long TotalBytes
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private int TotalDocuments
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public LoadBundleTaskProgress(int documentsLoaded, int totalDocuments, long bytesLoaded, long totalBytes, LoadBundleTaskState state) { }

	internal LoadBundleTaskProgress(LoadBundleTaskProgressProxy proxy) { }

	public virtual bool Equals(object obj) { }

	[CompilerGenerated]
	public long get_BytesLoaded() { }

	[CompilerGenerated]
	public int get_DocumentsLoaded() { }

	[CompilerGenerated]
	public LoadBundleTaskState get_State() { }

	[CompilerGenerated]
	public long get_TotalBytes() { }

	[CompilerGenerated]
	public int get_TotalDocuments() { }

	public virtual int GetHashCode() { }

	[CompilerGenerated]
	private void set_BytesLoaded(long value) { }

	[CompilerGenerated]
	private void set_DocumentsLoaded(int value) { }

	[CompilerGenerated]
	private void set_State(LoadBundleTaskState value) { }

	[CompilerGenerated]
	private void set_TotalBytes(long value) { }

	[CompilerGenerated]
	private void set_TotalDocuments(int value) { }

}


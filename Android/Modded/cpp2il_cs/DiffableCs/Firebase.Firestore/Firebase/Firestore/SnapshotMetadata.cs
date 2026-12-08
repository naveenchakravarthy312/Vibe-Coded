namespace Firebase.Firestore;

public sealed class SnapshotMetadata
{
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private bool <HasPendingWrites>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private bool <IsFromCache>k__BackingField; //Field offset: 0x11

	public private bool HasPendingWrites
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private bool IsFromCache
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public SnapshotMetadata(bool hasPendingWrites, bool isFromCache) { }

	internal static SnapshotMetadata ConvertFromProxy(SnapshotMetadataProxy metadata) { }

	internal SnapshotMetadataProxy ConvertToProxy() { }

	public virtual bool Equals(object obj) { }

	public bool Equals(SnapshotMetadata other) { }

	[CompilerGenerated]
	public bool get_HasPendingWrites() { }

	[CompilerGenerated]
	public bool get_IsFromCache() { }

	public virtual int GetHashCode() { }

	[CompilerGenerated]
	private void set_HasPendingWrites(bool value) { }

	[CompilerGenerated]
	private void set_IsFromCache(bool value) { }

}


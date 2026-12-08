namespace Firebase.Firestore;

internal class SnapshotMetadataProxy : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal SnapshotMetadataProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public SnapshotMetadataProxy() { }

	public SnapshotMetadataProxy(bool hasPendingWrites, bool isFromCache) { }

	public SnapshotMetadataProxy(SnapshotMetadataProxy other) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(SnapshotMetadataProxy obj) { }

	public bool has_pending_writes() { }

	public bool is_from_cache() { }

	internal static HandleRef swigRelease(SnapshotMetadataProxy obj) { }

	public virtual string ToString() { }

}


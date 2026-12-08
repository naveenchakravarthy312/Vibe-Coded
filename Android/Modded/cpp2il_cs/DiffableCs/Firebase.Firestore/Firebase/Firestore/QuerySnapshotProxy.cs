namespace Firebase.Firestore;

internal class QuerySnapshotProxy : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal QuerySnapshotProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(QuerySnapshotProxy obj) { }

	public override SnapshotMetadataProxy metadata() { }

	public override QueryProxy query() { }

	public override uint size() { }

	internal static HandleRef swigRelease(QuerySnapshotProxy obj) { }

}


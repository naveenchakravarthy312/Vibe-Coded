namespace Firebase.Firestore;

internal class DocumentSnapshotVector : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal DocumentSnapshotVector(IntPtr cPtr, bool cMemoryOwn) { }

	public DocumentSnapshotVector() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public DocumentSnapshotProxy GetCopy(uint i) { }

	internal static HandleRef getCPtr(DocumentSnapshotVector obj) { }

	public DocumentSnapshotProxy GetUnsafeView(uint i) { }

	public void PushBack(DocumentSnapshotProxy value) { }

	public uint Size() { }

	internal static HandleRef swigRelease(DocumentSnapshotVector obj) { }

}


namespace Firebase.Firestore;

internal class WriteBatchProxy : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal WriteBatchProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public override Task CommitAsync() { }

	public override WriteBatchProxy Delete(DocumentReferenceProxy document) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(WriteBatchProxy obj) { }

	internal static HandleRef swigRelease(WriteBatchProxy obj) { }

}


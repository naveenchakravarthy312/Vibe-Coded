namespace Firebase.Firestore;

internal class DocumentChangeVector : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal DocumentChangeVector(IntPtr cPtr, bool cMemoryOwn) { }

	public DocumentChangeVector() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public DocumentChangeProxy GetCopy(uint i) { }

	internal static HandleRef getCPtr(DocumentChangeVector obj) { }

	public DocumentChangeProxy GetUnsafeView(uint i) { }

	public void PushBack(DocumentChangeProxy value) { }

	public uint Size() { }

	internal static HandleRef swigRelease(DocumentChangeVector obj) { }

}


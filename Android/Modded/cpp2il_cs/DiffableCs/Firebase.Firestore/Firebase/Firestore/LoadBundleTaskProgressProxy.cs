namespace Firebase.Firestore;

internal class LoadBundleTaskProgressProxy : IDisposable
{
	internal enum State
	{
		Error = 0,
		InProgress = 1,
		Success = 2,
	}

	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal LoadBundleTaskProgressProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public long bytes_loaded() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	public int documents_loaded() { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(LoadBundleTaskProgressProxy obj) { }

	public State state() { }

	internal static HandleRef swigRelease(LoadBundleTaskProgressProxy obj) { }

	public long total_bytes() { }

	public int total_documents() { }

}


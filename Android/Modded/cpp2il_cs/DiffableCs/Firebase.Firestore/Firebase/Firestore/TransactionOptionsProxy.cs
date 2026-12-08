namespace Firebase.Firestore;

internal class TransactionOptionsProxy : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal TransactionOptionsProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public TransactionOptionsProxy() { }

	public TransactionOptionsProxy(TransactionOptionsProxy other) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(TransactionOptionsProxy obj) { }

	public int max_attempts() { }

	public void set_max_attempts(int maxAttempts) { }

	internal static HandleRef swigRelease(TransactionOptionsProxy obj) { }

}


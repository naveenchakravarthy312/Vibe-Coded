namespace Firebase.Firestore;

internal class TransactionManagerProxy : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal TransactionManagerProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public TransactionManagerProxy(FirestoreProxy firestore) { }

	public void CppDispose() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(TransactionManagerProxy obj) { }

	public Task RunTransactionAsync(int callbackId, TransactionOptionsProxy options, TransactionCallbackDelegate callback) { }

	internal static HandleRef swigRelease(TransactionManagerProxy obj) { }

}


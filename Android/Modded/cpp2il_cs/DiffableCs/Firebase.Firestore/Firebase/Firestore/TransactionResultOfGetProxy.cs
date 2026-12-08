namespace Firebase.Firestore;

internal class TransactionResultOfGetProxy : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal TransactionResultOfGetProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	public ErrorProxy error_code() { }

	public string error_message() { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(TransactionResultOfGetProxy obj) { }

	public bool is_valid() { }

	internal static HandleRef swigRelease(TransactionResultOfGetProxy obj) { }

	public DocumentSnapshotProxy TakeSnapshot() { }

}


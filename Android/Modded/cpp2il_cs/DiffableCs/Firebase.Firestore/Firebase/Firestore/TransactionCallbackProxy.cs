namespace Firebase.Firestore;

internal class TransactionCallbackProxy : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal TransactionCallbackProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public int callback_id() { }

	public bool Delete(DocumentReferenceProxy doc) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public TransactionResultOfGetProxy Get(DocumentReferenceProxy doc) { }

	internal static HandleRef getCPtr(TransactionCallbackProxy obj) { }

	public void OnCompletion(bool callbackSuccessful) { }

	public bool Set(DocumentReferenceProxy doc, FieldValueProxy data, SetOptionsProxy options) { }

	internal static HandleRef swigRelease(TransactionCallbackProxy obj) { }

	public bool Update(DocumentReferenceProxy doc, FieldValueProxy fieldValue) { }

	public bool Update(DocumentReferenceProxy doc, FieldToValueMap wrapper) { }

	public bool Update(DocumentReferenceProxy doc, FieldPathToValueMap wrapper) { }

}


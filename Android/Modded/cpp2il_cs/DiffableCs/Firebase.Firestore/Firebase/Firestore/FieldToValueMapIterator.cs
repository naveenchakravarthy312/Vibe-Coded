namespace Firebase.Firestore;

internal class FieldToValueMapIterator : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal FieldToValueMapIterator(IntPtr cPtr, bool cMemoryOwn) { }

	public void Advance() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(FieldToValueMapIterator obj) { }

	public bool HasMore() { }

	public string KeyCopy() { }

	internal static HandleRef swigRelease(FieldToValueMapIterator obj) { }

	public string UnsafeKeyView() { }

	public FieldValueProxy UnsafeValueView() { }

	public FieldValueProxy ValueCopy() { }

}


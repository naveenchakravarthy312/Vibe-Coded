namespace Firebase.Firestore;

internal class FieldPathToValueMapIterator : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal FieldPathToValueMapIterator(IntPtr cPtr, bool cMemoryOwn) { }

	public void Advance() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(FieldPathToValueMapIterator obj) { }

	public bool HasMore() { }

	public FieldPathProxy KeyCopy() { }

	internal static HandleRef swigRelease(FieldPathToValueMapIterator obj) { }

	public FieldPathProxy UnsafeKeyView() { }

	public FieldValueProxy UnsafeValueView() { }

	public FieldValueProxy ValueCopy() { }

}


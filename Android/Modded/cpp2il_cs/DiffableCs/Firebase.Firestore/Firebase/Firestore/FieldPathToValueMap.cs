namespace Firebase.Firestore;

internal class FieldPathToValueMap : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal FieldPathToValueMap(IntPtr cPtr, bool cMemoryOwn) { }

	public FieldPathToValueMap() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public FieldValueProxy GetCopy(FieldPathProxy key) { }

	internal static HandleRef getCPtr(FieldPathToValueMap obj) { }

	public FieldValueProxy GetUnsafeView(FieldPathProxy key) { }

	public void Insert(FieldPathProxy key, FieldValueProxy value) { }

	public FieldPathToValueMapIterator Iterator() { }

	public uint Size() { }

	internal static HandleRef swigRelease(FieldPathToValueMap obj) { }

}


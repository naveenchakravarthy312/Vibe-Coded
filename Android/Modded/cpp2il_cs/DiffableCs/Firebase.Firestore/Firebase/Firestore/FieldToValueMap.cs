namespace Firebase.Firestore;

internal class FieldToValueMap : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal FieldToValueMap(IntPtr cPtr, bool cMemoryOwn) { }

	public FieldToValueMap() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public FieldValueProxy GetCopy(string key) { }

	internal static HandleRef getCPtr(FieldToValueMap obj) { }

	public FieldValueProxy GetUnsafeView(string key) { }

	public void Insert(string key, FieldValueProxy value) { }

	public FieldToValueMapIterator Iterator() { }

	public uint Size() { }

	internal static HandleRef swigRelease(FieldToValueMap obj) { }

}


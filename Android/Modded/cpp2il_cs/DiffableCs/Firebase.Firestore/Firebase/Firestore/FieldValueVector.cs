namespace Firebase.Firestore;

internal class FieldValueVector : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal FieldValueVector(IntPtr cPtr, bool cMemoryOwn) { }

	public FieldValueVector() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public FieldValueProxy GetCopy(uint i) { }

	internal static HandleRef getCPtr(FieldValueVector obj) { }

	public FieldValueProxy GetUnsafeView(uint i) { }

	public void PushBack(FieldValueProxy value) { }

	public uint Size() { }

	internal static HandleRef swigRelease(FieldValueVector obj) { }

}


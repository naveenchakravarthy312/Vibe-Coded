namespace Firebase.Firestore;

internal class FieldPathVector : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal FieldPathVector(IntPtr cPtr, bool cMemoryOwn) { }

	public FieldPathVector() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public FieldPathProxy GetCopy(uint i) { }

	internal static HandleRef getCPtr(FieldPathVector obj) { }

	public FieldPathProxy GetUnsafeView(uint i) { }

	public void PushBack(FieldPathProxy value) { }

	public uint Size() { }

	internal static HandleRef swigRelease(FieldPathVector obj) { }

}


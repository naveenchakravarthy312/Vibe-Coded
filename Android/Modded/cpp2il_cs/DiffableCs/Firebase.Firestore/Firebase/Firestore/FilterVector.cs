namespace Firebase.Firestore;

internal class FilterVector : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal FilterVector(IntPtr cPtr, bool cMemoryOwn) { }

	public FilterVector() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public FilterProxy GetCopy(uint i) { }

	internal static HandleRef getCPtr(FilterVector obj) { }

	public FilterProxy GetUnsafeView(uint i) { }

	public void PushBack(FilterProxy value) { }

	public uint Size() { }

	internal static HandleRef swigRelease(FilterVector obj) { }

}


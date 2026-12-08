namespace Firebase;

internal class FutureBase : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal FutureBase(IntPtr cPtr, bool cMemoryOwn) { }

	public FutureBase() { }

	public FutureBase(FutureBase rhs) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	public int error() { }

	public string error_message() { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(FutureBase obj) { }

	public void Release() { }

	public FutureStatus status() { }

	internal static HandleRef swigRelease(FutureBase obj) { }

}


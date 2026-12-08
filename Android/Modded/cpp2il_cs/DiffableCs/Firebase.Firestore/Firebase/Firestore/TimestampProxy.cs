namespace Firebase.Firestore;

internal class TimestampProxy : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal TimestampProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public TimestampProxy() { }

	public TimestampProxy(long seconds, int nanoseconds) { }

	public TimestampProxy(TimestampProxy other) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(TimestampProxy obj) { }

	public int nanoseconds() { }

	public static TimestampProxy Now() { }

	public long seconds() { }

	internal static HandleRef swigRelease(TimestampProxy obj) { }

	public virtual string ToString() { }

}


namespace Firebase.Firestore;

internal class GeoPointProxy : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal GeoPointProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public GeoPointProxy(double latitude, double longitude) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(GeoPointProxy obj) { }

	public double latitude() { }

	public double longitude() { }

	internal static HandleRef swigRelease(GeoPointProxy obj) { }

}


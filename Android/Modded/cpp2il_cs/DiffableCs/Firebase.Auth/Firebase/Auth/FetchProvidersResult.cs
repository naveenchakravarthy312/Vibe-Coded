namespace Firebase.Auth;

internal sealed class FetchProvidersResult : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	private bool swigCMemOwn; //Field offset: 0x20

	public IEnumerable<String> Providers
	{
		 get { } //Length: 268
	}

	internal FetchProvidersResult(IntPtr cPtr, bool cMemoryOwn) { }

	public FetchProvidersResult() { }

	public override void Dispose() { }

	public void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public IEnumerable<String> get_Providers() { }

	internal static HandleRef getCPtr(FetchProvidersResult obj) { }

	internal static HandleRef swigRelease(FetchProvidersResult obj) { }

}


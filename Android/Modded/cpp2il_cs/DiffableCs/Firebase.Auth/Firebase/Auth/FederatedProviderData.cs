namespace Firebase.Auth;

public class FederatedProviderData : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public string ProviderId
	{
		 get { } //Length: 212
		 set { } //Length: 216
	}

	internal FederatedProviderData(IntPtr cPtr, bool cMemoryOwn) { }

	public FederatedProviderData() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public string get_ProviderId() { }

	internal static HandleRef getCPtr(FederatedProviderData obj) { }

	public void set_ProviderId(string value) { }

	internal static HandleRef swigRelease(FederatedProviderData obj) { }

}


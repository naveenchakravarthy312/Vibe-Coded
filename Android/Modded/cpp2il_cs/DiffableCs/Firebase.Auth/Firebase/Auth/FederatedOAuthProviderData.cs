namespace Firebase.Auth;

public class FederatedOAuthProviderData : FederatedProviderData
{
	private HandleRef swigCPtr; //Field offset: 0x28

	public IDictionary<String, String> CustomParameters
	{
		 get { } //Length: 268
		 set { } //Length: 940
	}

	public IEnumerable<String> Scopes
	{
		 get { } //Length: 268
		 set { } //Length: 928
	}

	internal FederatedOAuthProviderData(IntPtr cPtr, bool cMemoryOwn) { }

	public FederatedOAuthProviderData() { }

	public FederatedOAuthProviderData(string provider) { }

	public virtual void Dispose(bool disposing) { }

	public IDictionary<String, String> get_CustomParameters() { }

	public IEnumerable<String> get_Scopes() { }

	internal static HandleRef getCPtr(FederatedOAuthProviderData obj) { }

	public void set_CustomParameters(IDictionary<String, String> value) { }

	public void set_Scopes(IEnumerable<String> value) { }

	internal static HandleRef swigRelease(FederatedOAuthProviderData obj) { }

}


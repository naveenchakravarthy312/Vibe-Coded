namespace Firebase.Auth;

public sealed class FederatedOAuthProvider : FederatedAuthProvider
{
	private HandleRef swigCPtr; //Field offset: 0x28

	internal FederatedOAuthProvider(IntPtr cPtr, bool cMemoryOwn) { }

	public FederatedOAuthProvider() { }

	public FederatedOAuthProvider(FederatedOAuthProviderData providerData) { }

	public virtual void Dispose(bool disposing) { }

	internal static HandleRef getCPtr(FederatedOAuthProvider obj) { }

	public void SetProviderData(FederatedOAuthProviderData providerData) { }

	internal static HandleRef swigRelease(FederatedOAuthProvider obj) { }

}


namespace Firebase.Auth;

public sealed class AdditionalUserInfo : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	private bool swigCMemOwn; //Field offset: 0x20

	public IDictionary<String, Object> Profile
	{
		 get { } //Length: 20
	}

	internal VariantVariantMap ProfileInternal
	{
		internal get { } //Length: 268
	}

	public string ProviderId
	{
		 get { } //Length: 212
	}

	public Credential UpdatedCredential
	{
		 get { } //Length: 264
		 set { } //Length: 236
	}

	public string UserName
	{
		 get { } //Length: 212
	}

	internal AdditionalUserInfo(IntPtr cPtr, bool cMemoryOwn) { }

	public override void Dispose() { }

	public void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public IDictionary<String, Object> get_Profile() { }

	internal VariantVariantMap get_ProfileInternal() { }

	public string get_ProviderId() { }

	public Credential get_UpdatedCredential() { }

	public string get_UserName() { }

	internal static HandleRef getCPtr(AdditionalUserInfo obj) { }

	public void set_UpdatedCredential(Credential value) { }

	internal static HandleRef swigRelease(AdditionalUserInfo obj) { }

}


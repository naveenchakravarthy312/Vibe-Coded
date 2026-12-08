namespace Firebase.Auth;

public sealed class AuthResult : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	private bool swigCMemOwn; //Field offset: 0x20
	internal FirebaseAuth authProxy; //Field offset: 0x28

	public AdditionalUserInfo AdditionalUserInfo
	{
		 get { } //Length: 4
	}

	internal AdditionalUserInfo AdditionalUserInfoInternal
	{
		internal get { } //Length: 264
	}

	public Credential Credential
	{
		 get { } //Length: 4
	}

	internal Credential CredentialInternal
	{
		internal get { } //Length: 264
	}

	public FirebaseUser User
	{
		 get { } //Length: 16
	}

	internal FirebaseUserInternal UserInternal
	{
		internal get { } //Length: 264
		internal set { } //Length: 236
	}

	internal AuthResult(IntPtr cPtr, bool cMemoryOwn) { }

	public AuthResult() { }

	public override void Dispose() { }

	public void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public AdditionalUserInfo get_AdditionalUserInfo() { }

	internal AdditionalUserInfo get_AdditionalUserInfoInternal() { }

	public Credential get_Credential() { }

	internal Credential get_CredentialInternal() { }

	public FirebaseUser get_User() { }

	internal FirebaseUserInternal get_UserInternal() { }

	internal static HandleRef getCPtr(AuthResult obj) { }

	internal void set_UserInternal(FirebaseUserInternal value) { }

	internal static HandleRef swigRelease(AuthResult obj) { }

}


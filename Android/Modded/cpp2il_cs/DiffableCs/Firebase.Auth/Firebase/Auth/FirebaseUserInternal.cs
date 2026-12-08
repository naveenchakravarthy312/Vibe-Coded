namespace Firebase.Auth;

internal sealed class FirebaseUserInternal : UserInfoInterface
{
	private HandleRef swigCPtr; //Field offset: 0x28

	public string DisplayName
	{
		 get { } //Length: 212
	}

	public string Email
	{
		 get { } //Length: 212
	}

	public bool IsAnonymous
	{
		 get { } //Length: 212
	}

	public bool IsEmailVerified
	{
		 get { } //Length: 212
	}

	public UserMetadata Metadata
	{
		 get { } //Length: 264
	}

	public string PhoneNumber
	{
		 get { } //Length: 212
	}

	internal string PhotoUrlInternal
	{
		internal get { } //Length: 212
	}

	public IEnumerable<IUserInfo> ProviderData
	{
		 get { } //Length: 640
	}

	public string ProviderId
	{
		 get { } //Length: 212
	}

	public string UserId
	{
		 get { } //Length: 212
	}

	internal FirebaseUserInternal(IntPtr cPtr, bool cMemoryOwn) { }

	internal FirebaseUserInternal() { }

	internal FirebaseUserInternal(FirebaseUserInternal arg0) { }

	public Task DeleteAsync() { }

	public virtual void Dispose(bool disposing) { }

	internal bool EqualToInternal(FirebaseUserInternal user) { }

	public string get_DisplayName() { }

	public string get_Email() { }

	public bool get_IsAnonymous() { }

	public bool get_IsEmailVerified() { }

	public UserMetadata get_Metadata() { }

	public string get_PhoneNumber() { }

	internal string get_PhotoUrlInternal() { }

	public IEnumerable<IUserInfo> get_ProviderData() { }

	public string get_ProviderId() { }

	public string get_UserId() { }

	internal static HandleRef getCPtr(FirebaseUserInternal obj) { }

	public bool IsValid() { }

	internal Task<AuthResult> LinkWithCredentialInternalAsync(Credential credential) { }

	internal Task<AuthResult> LinkWithProviderInternalAsync(FederatedAuthProvider provider) { }

	internal Task<AuthResult> ReauthenticateAndRetrieveDataInternalAsync(Credential credential) { }

	public Task ReauthenticateAsync(Credential credential) { }

	internal Task<AuthResult> ReauthenticateWithProviderInternalAsync(FederatedAuthProvider provider) { }

	public Task ReloadAsync() { }

	public Task SendEmailVerificationAsync() { }

	public Task SendEmailVerificationBeforeUpdatingEmailAsync(string email) { }

	internal static HandleRef swigRelease(FirebaseUserInternal obj) { }

	public Task<String> TokenAsync(bool forceRefresh) { }

	internal Task<AuthResult> UnlinkInternalAsync(string provider) { }

	public Task UpdatePasswordAsync(string password) { }

	internal Task<FirebaseUserInternal> UpdatePhoneNumberCredentialInternalAsync(PhoneAuthCredential credential) { }

	public Task UpdateUserProfileAsync(UserProfile profile) { }

}


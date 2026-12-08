namespace Firebase.Auth;

public sealed class FirebaseUser : UserInfoInterface
{
	[CompilerGenerated]
	private sealed class <LinkWithCredentialAsync>d__6 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x10
		public AsyncTaskMethodBuilder<AuthResult> <>t__builder; //Field offset: 0x18
		public Credential credential; //Field offset: 0x30
		public FirebaseUser <>4__this; //Field offset: 0x38
		private FirebaseUserInternal <userInternal>5__1; //Field offset: 0x40
		private AuthResult <result>5__2; //Field offset: 0x48
		private AuthResult <>s__3; //Field offset: 0x50
		private TaskAwaiter<AuthResult> <>u__1; //Field offset: 0x58

		public <LinkWithCredentialAsync>d__6() { }

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private sealed class <LinkWithProviderAsync>d__5 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x10
		public AsyncTaskMethodBuilder<AuthResult> <>t__builder; //Field offset: 0x18
		public FederatedAuthProvider provider; //Field offset: 0x30
		public FirebaseUser <>4__this; //Field offset: 0x38
		private FirebaseUserInternal <userInternal>5__1; //Field offset: 0x40
		private AuthResult <result>5__2; //Field offset: 0x48
		private AuthResult <>s__3; //Field offset: 0x50
		private TaskAwaiter<AuthResult> <>u__1; //Field offset: 0x58

		public <LinkWithProviderAsync>d__5() { }

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private sealed class <ReauthenticateAndRetrieveDataAsync>d__7 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x10
		public AsyncTaskMethodBuilder<AuthResult> <>t__builder; //Field offset: 0x18
		public Credential credential; //Field offset: 0x30
		public FirebaseUser <>4__this; //Field offset: 0x38
		private FirebaseUserInternal <userInternal>5__1; //Field offset: 0x40
		private AuthResult <result>5__2; //Field offset: 0x48
		private AuthResult <>s__3; //Field offset: 0x50
		private TaskAwaiter<AuthResult> <>u__1; //Field offset: 0x58

		public <ReauthenticateAndRetrieveDataAsync>d__7() { }

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private sealed class <ReauthenticateWithProviderAsync>d__4 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x10
		public AsyncTaskMethodBuilder<AuthResult> <>t__builder; //Field offset: 0x18
		public FederatedAuthProvider provider; //Field offset: 0x30
		public FirebaseUser <>4__this; //Field offset: 0x38
		private FirebaseUserInternal <userInternal>5__1; //Field offset: 0x40
		private AuthResult <result>5__2; //Field offset: 0x48
		private AuthResult <>s__3; //Field offset: 0x50
		private TaskAwaiter<AuthResult> <>u__1; //Field offset: 0x58

		public <ReauthenticateWithProviderAsync>d__4() { }

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private sealed class <UnlinkAsync>d__8 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x10
		public AsyncTaskMethodBuilder<AuthResult> <>t__builder; //Field offset: 0x18
		public string provider; //Field offset: 0x30
		public FirebaseUser <>4__this; //Field offset: 0x38
		private FirebaseUserInternal <userInternal>5__1; //Field offset: 0x40
		private AuthResult <result>5__2; //Field offset: 0x48
		private AuthResult <>s__3; //Field offset: 0x50
		private TaskAwaiter<AuthResult> <>u__1; //Field offset: 0x58

		public <UnlinkAsync>d__8() { }

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private sealed class <UpdatePhoneNumberCredentialAsync>d__9 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x10
		public AsyncTaskMethodBuilder<FirebaseUser> <>t__builder; //Field offset: 0x18
		public PhoneAuthCredential credential; //Field offset: 0x30
		public FirebaseUser <>4__this; //Field offset: 0x38
		private FirebaseUserInternal <userInternal>5__1; //Field offset: 0x40
		private TaskAwaiter<FirebaseUserInternal> <>u__1; //Field offset: 0x48

		public <UpdatePhoneNumberCredentialAsync>d__9() { }

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	private FirebaseAuth authProxy; //Field offset: 0x28

	public string DisplayName
	{
		 get { } //Length: 24
	}

	public string Email
	{
		 get { } //Length: 24
	}

	public bool IsAnonymous
	{
		 get { } //Length: 24
	}

	public bool IsEmailVerified
	{
		 get { } //Length: 24
	}

	public UserMetadata Metadata
	{
		 get { } //Length: 24
	}

	public string PhoneNumber
	{
		 get { } //Length: 24
	}

	public Uri PhotoUrl
	{
		 get { } //Length: 116
	}

	public IEnumerable<IUserInfo> ProviderData
	{
		 get { } //Length: 24
	}

	public string ProviderId
	{
		 get { } //Length: 24
	}

	public string UserId
	{
		 get { } //Length: 24
	}

	internal FirebaseUser(FirebaseAuth auth) { }

	private void CompleteAuthResult(AuthResult authResult) { }

	public Task DeleteAsync() { }

	public string get_DisplayName() { }

	public string get_Email() { }

	public bool get_IsAnonymous() { }

	public bool get_IsEmailVerified() { }

	public UserMetadata get_Metadata() { }

	public string get_PhoneNumber() { }

	public Uri get_PhotoUrl() { }

	public IEnumerable<IUserInfo> get_ProviderData() { }

	public string get_ProviderId() { }

	public string get_UserId() { }

	private FirebaseUserInternal GetValidFirebaseUserInternal() { }

	public bool IsValid() { }

	[AsyncStateMachine(typeof(<LinkWithCredentialAsync>d__6))]
	[DebuggerStepThrough]
	public Task<AuthResult> LinkWithCredentialAsync(Credential credential) { }

	[AsyncStateMachine(typeof(<LinkWithProviderAsync>d__5))]
	[DebuggerStepThrough]
	public Task<AuthResult> LinkWithProviderAsync(FederatedAuthProvider provider) { }

	[AsyncStateMachine(typeof(<ReauthenticateAndRetrieveDataAsync>d__7))]
	[DebuggerStepThrough]
	public Task<AuthResult> ReauthenticateAndRetrieveDataAsync(Credential credential) { }

	public Task ReauthenticateAsync(Credential credential) { }

	[AsyncStateMachine(typeof(<ReauthenticateWithProviderAsync>d__4))]
	[DebuggerStepThrough]
	public Task<AuthResult> ReauthenticateWithProviderAsync(FederatedAuthProvider provider) { }

	public Task ReloadAsync() { }

	public Task SendEmailVerificationAsync() { }

	public Task SendEmailVerificationBeforeUpdatingEmailAsync(string email) { }

	public Task<String> TokenAsync(bool forceRefresh) { }

	[AsyncStateMachine(typeof(<UnlinkAsync>d__8))]
	[DebuggerStepThrough]
	public Task<AuthResult> UnlinkAsync(string provider) { }

	public Task UpdatePasswordAsync(string password) { }

	[AsyncStateMachine(typeof(<UpdatePhoneNumberCredentialAsync>d__9))]
	[DebuggerStepThrough]
	public Task<FirebaseUser> UpdatePhoneNumberCredentialAsync(PhoneAuthCredential credential) { }

	public Task UpdateUserProfileAsync(UserProfile profile) { }

}


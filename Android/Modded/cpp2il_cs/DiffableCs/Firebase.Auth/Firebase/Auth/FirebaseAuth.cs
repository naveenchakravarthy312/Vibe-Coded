namespace Firebase.Auth;

public sealed class FirebaseAuth : IDisposable
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action<FirebaseAuth> <>9__23_0; //Field offset: 0x8
		public static Action<FirebaseAuth> <>9__24_0; //Field offset: 0x10

		private static <>c() { }

		public <>c() { }

		internal void <IdTokenChangedFunction>b__24_0(FirebaseAuth auth) { }

		internal void <StateChangedFunction>b__23_0(FirebaseAuth auth) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass19_0
	{
		public FirebaseAuth auth; //Field offset: 0x10
		public FirebaseApp app; //Field offset: 0x18

		public <>c__DisplayClass19_0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass19_1
	{
		public InitResult init_result; //Field offset: 0x10
		public <>c__DisplayClass19_0 CS$<>8__locals1; //Field offset: 0x18

		public <>c__DisplayClass19_1() { }

		internal void <GetAuth>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass22_0
	{
		public Action<FirebaseAuth> stateChangeClosure; //Field offset: 0x10

		public <>c__DisplayClass22_0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass22_1
	{
		public FirebaseAuth auth; //Field offset: 0x10
		public <>c__DisplayClass22_0 CS$<>8__locals1; //Field offset: 0x18

		public <>c__DisplayClass22_1() { }

		internal void <ForwardStateChange>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass43_0
	{
		public TaskCompletionSource<IEnumerable`1<String>> taskCompletionSource; //Field offset: 0x10

		public <>c__DisplayClass43_0() { }

		internal void <FetchProvidersForEmailAsync>b__0(Task<FetchProvidersResult> t) { }

	}

	[CompilerGenerated]
	private sealed class <CreateUserWithEmailAndPasswordAsync>d__52 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x10
		public AsyncTaskMethodBuilder<AuthResult> <>t__builder; //Field offset: 0x18
		public string email; //Field offset: 0x30
		public string password; //Field offset: 0x38
		public FirebaseAuth <>4__this; //Field offset: 0x40
		private AuthResult <result>5__1; //Field offset: 0x48
		private AuthResult <>s__2; //Field offset: 0x50
		private TaskAwaiter<AuthResult> <>u__1; //Field offset: 0x58

		public <CreateUserWithEmailAndPasswordAsync>d__52() { }

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private sealed class <SignInAndRetrieveDataWithCredentialAsync>d__49 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x10
		public AsyncTaskMethodBuilder<AuthResult> <>t__builder; //Field offset: 0x18
		public Credential credential; //Field offset: 0x30
		public FirebaseAuth <>4__this; //Field offset: 0x38
		private AuthResult <result>5__1; //Field offset: 0x40
		private AuthResult <>s__2; //Field offset: 0x48
		private TaskAwaiter<AuthResult> <>u__1; //Field offset: 0x50

		public <SignInAndRetrieveDataWithCredentialAsync>d__49() { }

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private sealed class <SignInAnonymouslyAsync>d__50 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x10
		public AsyncTaskMethodBuilder<AuthResult> <>t__builder; //Field offset: 0x18
		public FirebaseAuth <>4__this; //Field offset: 0x30
		private AuthResult <result>5__1; //Field offset: 0x38
		private AuthResult <>s__2; //Field offset: 0x40
		private TaskAwaiter<AuthResult> <>u__1; //Field offset: 0x48

		public <SignInAnonymouslyAsync>d__50() { }

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private sealed class <SignInWithCredentialAsync>d__48 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x10
		public AsyncTaskMethodBuilder<FirebaseUser> <>t__builder; //Field offset: 0x18
		public Credential credential; //Field offset: 0x30
		public FirebaseAuth <>4__this; //Field offset: 0x38
		private TaskAwaiter<FirebaseUserInternal> <>u__1; //Field offset: 0x40

		public <SignInWithCredentialAsync>d__48() { }

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private sealed class <SignInWithCustomTokenAsync>d__47 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x10
		public AsyncTaskMethodBuilder<AuthResult> <>t__builder; //Field offset: 0x18
		public string token; //Field offset: 0x30
		public FirebaseAuth <>4__this; //Field offset: 0x38
		private AuthResult <result>5__1; //Field offset: 0x40
		private AuthResult <>s__2; //Field offset: 0x48
		private TaskAwaiter<AuthResult> <>u__1; //Field offset: 0x50

		public <SignInWithCustomTokenAsync>d__47() { }

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private sealed class <SignInWithEmailAndPasswordAsync>d__51 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x10
		public AsyncTaskMethodBuilder<AuthResult> <>t__builder; //Field offset: 0x18
		public string email; //Field offset: 0x30
		public string password; //Field offset: 0x38
		public FirebaseAuth <>4__this; //Field offset: 0x40
		private AuthResult <result>5__1; //Field offset: 0x48
		private AuthResult <>s__2; //Field offset: 0x50
		private TaskAwaiter<AuthResult> <>u__1; //Field offset: 0x58

		public <SignInWithEmailAndPasswordAsync>d__51() { }

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private sealed class <SignInWithProviderAsync>d__11 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x10
		public AsyncTaskMethodBuilder<AuthResult> <>t__builder; //Field offset: 0x18
		public FederatedAuthProvider provider; //Field offset: 0x30
		public FirebaseAuth <>4__this; //Field offset: 0x38
		private AuthResult <result>5__1; //Field offset: 0x40
		private AuthResult <>s__2; //Field offset: 0x48
		private TaskAwaiter<AuthResult> <>u__1; //Field offset: 0x50

		public <SignInWithProviderAsync>d__11() { }

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	public sealed class StateChangedDelegate : MulticastDelegate
	{

		public StateChangedDelegate(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(IntPtr authCPtr, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(IntPtr authCPtr) { }

	}

	private static Dictionary<IntPtr, FirebaseAuth> appCPtrToAuth; //Field offset: 0x0
	private HandleRef swigCPtr; //Field offset: 0x10
	private bool swigCMemOwn; //Field offset: 0x20
	private FirebaseApp appProxy; //Field offset: 0x28
	private IntPtr appCPtr; //Field offset: 0x30
	private IntPtr authStateListener; //Field offset: 0x38
	private IntPtr idTokenListener; //Field offset: 0x40
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private EventHandler stateChangedImpl; //Field offset: 0x48
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private EventHandler idTokenChangedImpl; //Field offset: 0x50
	private bool persistentLoaded; //Field offset: 0x58
	private FirebaseUser currentUser; //Field offset: 0x60

	public event EventHandler IdTokenChanged
	{
		 add { } //Length: 152
		 remove { } //Length: 4
	}

	private event EventHandler idTokenChangedImpl
	{
		[CompilerGenerated]
		private add { } //Length: 156
		[CompilerGenerated]
		private remove { } //Length: 156
	}

	public event EventHandler StateChanged
	{
		 add { } //Length: 152
		 remove { } //Length: 4
	}

	private event EventHandler stateChangedImpl
	{
		[CompilerGenerated]
		private add { } //Length: 156
		[CompilerGenerated]
		private remove { } //Length: 156
	}

	public FirebaseApp App
	{
		 get { } //Length: 8
	}

	public FirebaseUser CurrentUser
	{
		 get { } //Length: 172
	}

	internal FirebaseUserInternal CurrentUserInternal
	{
		internal get { } //Length: 264
	}

	public static FirebaseAuth DefaultInstance
	{
		 get { } //Length: 132
	}

	public string LanguageCode
	{
		 get { } //Length: 4
		 set { } //Length: 4
	}

	private static FirebaseAuth() { }

	internal FirebaseAuth(IntPtr cPtr, bool cMemoryOwn) { }

	public void add_IdTokenChanged(EventHandler value) { }

	[CompilerGenerated]
	private void add_idTokenChangedImpl(EventHandler value) { }

	public void add_StateChanged(EventHandler value) { }

	[CompilerGenerated]
	private void add_stateChangedImpl(EventHandler value) { }

	[AsyncStateMachine(typeof(<CreateUserWithEmailAndPasswordAsync>d__52))]
	[DebuggerStepThrough]
	public Task<AuthResult> CreateUserWithEmailAndPasswordAsync(string email, string password) { }

	internal Task<AuthResult> CreateUserWithEmailAndPasswordInternalAsync(string email, string password) { }

	public override void Dispose() { }

	public void Dispose(bool disposing) { }

	private void DisposeInternal() { }

	public Task<IEnumerable`1<String>> FetchProvidersForEmailAsync(string email) { }

	internal Task<FetchProvidersResult> FetchProvidersForEmailInternalAsync(string email) { }

	protected virtual void Finalize() { }

	private static void ForwardStateChange(IntPtr appCPtr, Action<FirebaseAuth> stateChangeClosure) { }

	public FirebaseApp get_App() { }

	public FirebaseUser get_CurrentUser() { }

	internal FirebaseUserInternal get_CurrentUserInternal() { }

	public static FirebaseAuth get_DefaultInstance() { }

	public string get_LanguageCode() { }

	public static FirebaseAuth GetAuth(FirebaseApp app) { }

	internal static FirebaseAuth GetAuthInternal(FirebaseApp app, out InitResult init_result_out) { }

	internal static HandleRef getCPtr(FirebaseAuth obj) { }

	[MonoPInvokeCallback(typeof(StateChangedDelegate))]
	internal static void IdTokenChangedFunction(IntPtr appCPtr) { }

	internal string LanguageCodeInternal() { }

	internal static void LogHeartbeatInternal(FirebaseApp app) { }

	private void OnAppDisposed(object sender, EventArgs eventArgs) { }

	private static FirebaseAuth ProxyFromAppCPtr(IntPtr appCPtr) { }

	internal static void ReleaseReferenceInternal(FirebaseAuth instance) { }

	public void remove_IdTokenChanged(EventHandler value) { }

	[CompilerGenerated]
	private void remove_idTokenChangedImpl(EventHandler value) { }

	public void remove_StateChanged(EventHandler value) { }

	[CompilerGenerated]
	private void remove_stateChangedImpl(EventHandler value) { }

	public Task SendPasswordResetEmailAsync(string email) { }

	public void set_LanguageCode(string value) { }

	internal void SetLanguageCodeInternal(string LanguageCodeInternal) { }

	[AsyncStateMachine(typeof(<SignInAndRetrieveDataWithCredentialAsync>d__49))]
	[DebuggerStepThrough]
	public Task<AuthResult> SignInAndRetrieveDataWithCredentialAsync(Credential credential) { }

	internal Task<AuthResult> SignInAndRetrieveDataWithCredentialInternalAsync(Credential credential) { }

	[AsyncStateMachine(typeof(<SignInAnonymouslyAsync>d__50))]
	[DebuggerStepThrough]
	public Task<AuthResult> SignInAnonymouslyAsync() { }

	internal Task<AuthResult> SignInAnonymouslyInternalAsync() { }

	[AsyncStateMachine(typeof(<SignInWithCredentialAsync>d__48))]
	[DebuggerStepThrough]
	public Task<FirebaseUser> SignInWithCredentialAsync(Credential credential) { }

	internal Task<FirebaseUserInternal> SignInWithCredentialInternalAsync(Credential credential) { }

	[AsyncStateMachine(typeof(<SignInWithCustomTokenAsync>d__47))]
	[DebuggerStepThrough]
	public Task<AuthResult> SignInWithCustomTokenAsync(string token) { }

	internal Task<AuthResult> SignInWithCustomTokenInternalAsync(string custom_token) { }

	[AsyncStateMachine(typeof(<SignInWithEmailAndPasswordAsync>d__51))]
	[DebuggerStepThrough]
	public Task<AuthResult> SignInWithEmailAndPasswordAsync(string email, string password) { }

	internal Task<AuthResult> SignInWithEmailAndPasswordInternalAsync(string email, string password) { }

	[AsyncStateMachine(typeof(<SignInWithProviderAsync>d__11))]
	[DebuggerStepThrough]
	public Task<AuthResult> SignInWithProviderAsync(FederatedAuthProvider provider) { }

	internal Task<AuthResult> SignInWithProviderInternalAsync(FederatedAuthProvider provider) { }

	public void SignOut() { }

	[MonoPInvokeCallback(typeof(StateChangedDelegate))]
	internal static void StateChangedFunction(IntPtr appCPtr) { }

	internal static HandleRef swigRelease(FirebaseAuth obj) { }

	private void ThrowIfNull() { }

	public void UseAppLanguage() { }

}


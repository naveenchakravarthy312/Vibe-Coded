namespace Firebase.Auth;

public sealed class PhoneAuthProvider : IDisposable
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass10_0
	{
		public int callbackId; //Field offset: 0x10
		public string error; //Field offset: 0x18

		public <>c__DisplayClass10_0() { }

		internal void <VerificationFailedHandler>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass11_0
	{
		public IntPtr token; //Field offset: 0x10
		public int callbackId; //Field offset: 0x18
		public string verificationId; //Field offset: 0x20

		public <>c__DisplayClass11_0() { }

		internal void <CodeSentHandler>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass12_0
	{
		public int callbackId; //Field offset: 0x10
		public string verificationId; //Field offset: 0x18

		public <>c__DisplayClass12_0() { }

		internal void <TimeOutHandler>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass9_0
	{
		public IntPtr credential; //Field offset: 0x10
		public int callbackId; //Field offset: 0x18

		public <>c__DisplayClass9_0() { }

		internal void <VerificationCompletedHandler>b__0() { }

	}

	internal sealed class CodeAutoRetrievalTimeOut : MulticastDelegate
	{

		public CodeAutoRetrievalTimeOut(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(string verificationId, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(string verificationId) { }

	}

	internal sealed class CodeSent : MulticastDelegate
	{

		public CodeSent(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(string verificationId, ForceResendingToken forceResendingToken, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(string verificationId, ForceResendingToken forceResendingToken) { }

	}

	private class PhoneAuthDelegates
	{
		public VerificationCompleted verificationCompleted; //Field offset: 0x10
		public VerificationFailed verificationFailed; //Field offset: 0x18
		public CodeSent codeSent; //Field offset: 0x20
		public CodeAutoRetrievalTimeOut timeOut; //Field offset: 0x28

		public PhoneAuthDelegates() { }

	}

	internal sealed class VerificationCompleted : MulticastDelegate
	{

		public VerificationCompleted(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(PhoneAuthCredential credential, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(PhoneAuthCredential credential) { }

	}

	internal sealed class VerificationFailed : MulticastDelegate
	{

		public VerificationFailed(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(string error, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(string error) { }

	}

	private static int uidGenerator; //Field offset: 0x0
	private static Dictionary<Int32, PhoneAuthDelegates> authCallbacks; //Field offset: 0x8
	private static VerificationCompletedDelegate verificationCompletedDelegate; //Field offset: 0x10
	private static VerificationFailedDelegate verificationFailedDelegate; //Field offset: 0x18
	private static CodeSentDelegate codeSentDelegate; //Field offset: 0x20
	private static TimeOutDelegate timeOutDelegate; //Field offset: 0x28
	private static bool callbacksInitialized; //Field offset: 0x30
	private static Dictionary<FirebaseAuth, PhoneAuthProvider> CachedProviders; //Field offset: 0x38
	private Dictionary<Int32, IntPtr> cppListeners; //Field offset: 0x10
	private PhoneAuthProviderInternal InternalProvider; //Field offset: 0x18

	private static PhoneAuthProvider() { }

	internal PhoneAuthProvider(FirebaseAuth auth) { }

	[MonoPInvokeCallback(typeof(CodeSentDelegate))]
	private static void CodeSentHandler(int callbackId, string verificationId, IntPtr token) { }

	public override void Dispose() { }

	public PhoneAuthCredential GetCredential(string verificationId, string verificationCode) { }

	public static PhoneAuthProvider GetInstance(FirebaseAuth auth) { }

	private static void InitializeCallbacks() { }

	private static int SaveCallbacks(VerificationCompleted verificationCompleted, VerificationFailed verificationFailed, CodeSent codeSent, CodeAutoRetrievalTimeOut timeOut) { }

	[MonoPInvokeCallback(typeof(TimeOutDelegate))]
	private static void TimeOutHandler(int callbackId, string verificationId) { }

	[MonoPInvokeCallback(typeof(VerificationCompletedDelegate))]
	private static void VerificationCompletedHandler(int callbackId, IntPtr credential) { }

	[MonoPInvokeCallback(typeof(VerificationFailedDelegate))]
	private static void VerificationFailedHandler(int callbackId, string error) { }

	public void VerifyPhoneNumber(PhoneAuthOptions options, VerificationCompleted verificationCompleted, VerificationFailed verificationFailed, CodeSent codeSent, CodeAutoRetrievalTimeOut codeAutoRetrievalTimeOut) { }

}


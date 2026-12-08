namespace Firebase.Auth;

internal class PhoneAuthProviderInternal : IDisposable
{
	internal sealed class CodeSentDelegate : MulticastDelegate
	{

		public CodeSentDelegate(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(int callbackId, string verificationId, IntPtr token, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(int callbackId, string verificationId, IntPtr token) { }

	}

	internal sealed class TimeOutDelegate : MulticastDelegate
	{

		public TimeOutDelegate(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(int callbackId, string verificationId, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(int callbackId, string verificationId) { }

	}

	internal sealed class VerificationCompletedDelegate : MulticastDelegate
	{

		public VerificationCompletedDelegate(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(int callbackId, IntPtr credential, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(int callbackId, IntPtr credential) { }

	}

	internal sealed class VerificationFailedDelegate : MulticastDelegate
	{

		public VerificationFailedDelegate(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(int callbackId, string error, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(int callbackId, string error) { }

	}

	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public static string ProviderId
	{
		 get { } //Length: 196
	}

	internal PhoneAuthProviderInternal(IntPtr cPtr, bool cMemoryOwn) { }

	internal void DestroyListenerImplInternal(IntPtr listener) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public static string get_ProviderId() { }

	internal static HandleRef getCPtr(PhoneAuthProviderInternal obj) { }

	public PhoneAuthCredential GetCredential(string verificationId, string verificationCode) { }

	internal static PhoneAuthProviderInternal GetInstance(FirebaseAuth auth) { }

	public static void SetCallbacks(VerificationCompletedDelegate completedCallback, VerificationFailedDelegate failedCallback, CodeSentDelegate sentCallback, TimeOutDelegate timeOutCallback) { }

	internal static HandleRef swigRelease(PhoneAuthProviderInternal obj) { }

	internal IntPtr VerifyPhoneNumberInternal(PhoneAuthOptions options, int callback_id) { }

}


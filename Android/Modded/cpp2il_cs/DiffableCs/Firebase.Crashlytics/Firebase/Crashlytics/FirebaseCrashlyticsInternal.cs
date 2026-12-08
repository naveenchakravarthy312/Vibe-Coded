namespace Firebase.Crashlytics;

internal class FirebaseCrashlyticsInternal : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal bool IsDisposed
	{
		internal get { } //Length: 16
	}

	internal FirebaseCrashlyticsInternal(IntPtr cPtr, bool cMemoryOwn) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	internal bool get_IsDisposed() { }

	internal static HandleRef getCPtr(FirebaseCrashlyticsInternal obj) { }

	internal static FirebaseCrashlyticsInternal GetInstance(FirebaseApp app, out InitResult init_result_out) { }

	internal static FirebaseCrashlyticsInternal GetInstance(FirebaseApp app) { }

	public bool IsCrashlyticsCollectionEnabled() { }

	public void Log(string message) { }

	public void LogException(string name, string reason, StackFrames frames) { }

	public void LogExceptionAsFatal(string name, string reason, StackFrames frames) { }

	public void SetCrashlyticsCollectionEnabled(bool enabled) { }

	public void SetCustomKey(string key, string value) { }

	public void SetUserId(string id) { }

	internal static HandleRef swigRelease(FirebaseCrashlyticsInternal obj) { }

}


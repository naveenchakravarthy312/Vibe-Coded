namespace Firebase.Crashlytics;

internal class AndroidImpl : Impl
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass10_0
	{
		public AndroidImpl <>4__this; //Field offset: 0x10
		public string key; //Field offset: 0x18
		public string value; //Field offset: 0x20

		public <>c__DisplayClass10_0() { }

		internal void <SetCustomKey>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass11_0
	{
		public AndroidImpl <>4__this; //Field offset: 0x10
		public string identifier; //Field offset: 0x18

		public <>c__DisplayClass11_0() { }

		internal void <SetUserId>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass12_0
	{
		public AndroidImpl <>4__this; //Field offset: 0x10
		public LoggedException loggedException; //Field offset: 0x18
		public StackFrames frames; //Field offset: 0x20

		public <>c__DisplayClass12_0() { }

		internal void <LogException>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass13_0
	{
		public AndroidImpl <>4__this; //Field offset: 0x10
		public LoggedException loggedException; //Field offset: 0x18
		public StackFrames frames; //Field offset: 0x20

		public <>c__DisplayClass13_0() { }

		internal void <LogExceptionAsFatal>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass15_0
	{
		public AndroidImpl <>4__this; //Field offset: 0x10
		public bool enabled; //Field offset: 0x18

		public <>c__DisplayClass15_0() { }

		internal void <SetCrashlyticsCollectionEnabled>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass9_0
	{
		public AndroidImpl <>4__this; //Field offset: 0x10
		public string message; //Field offset: 0x18

		public <>c__DisplayClass9_0() { }

		internal void <Log>b__0() { }

	}

	private FirebaseCrashlyticsInternal crashlyticsInternal; //Field offset: 0x10
	private readonly FirebaseApp firebaseApp; //Field offset: 0x18

	internal AndroidImpl() { }

	[CompilerGenerated]
	private bool <IsCrashlyticsCollectionEnabled>b__14_0() { }

	private T CallInternalMethod(Func<T> methodCall, string operation, T errorValue = null) { }

	private void CallInternalMethod(Action methodCall, string operation) { }

	private void Dispose() { }

	protected virtual void Finalize() { }

	public virtual bool IsCrashlyticsCollectionEnabled() { }

	public virtual bool IsSDKInitialized() { }

	public virtual void Log(string message) { }

	public virtual void LogException(Exception exception) { }

	public virtual void LogExceptionAsFatal(Exception exception) { }

	private void LogOperationFailedWarningDueToShutdown(string operation) { }

	public virtual void SetCrashlyticsCollectionEnabled(bool enabled) { }

	public virtual void SetCustomKey(string key, string value) { }

	public virtual void SetUserId(string identifier) { }

}


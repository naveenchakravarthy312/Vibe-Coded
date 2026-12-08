namespace Firebase;

public sealed class FirebaseApp : IDisposable
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static CreateDelegate <>9__15_0; //Field offset: 0x8
		public static Func<Boolean> <>9__48_0; //Field offset: 0x10
		public static Func<DependencyStatus> <>9__56_0; //Field offset: 0x18
		public static Func<Task, Task`1<DependencyStatus>> <>9__57_1; //Field offset: 0x20
		public static Func<Task`1<DependencyStatus>, Task`1<DependencyStatus>> <>9__57_0; //Field offset: 0x28
		public static Action<Task> <>9__60_1; //Field offset: 0x30

		private static <>c() { }

		public <>c() { }

		internal Task<DependencyStatus> <CheckAndFixDependenciesAsync>b__57_0(Task<DependencyStatus> checkTask) { }

		internal Task<DependencyStatus> <CheckAndFixDependenciesAsync>b__57_1(Task t) { }

		internal DependencyStatus <CheckDependenciesAsync>b__56_0() { }

		internal FirebaseApp <Create>b__15_0() { }

		internal bool <CreateAndTrack>b__48_0() { }

		internal void <FixDependenciesAsync>b__60_1(Task t) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass16_0
	{
		public AppOptions options; //Field offset: 0x10

		public <>c__DisplayClass16_0() { }

		internal FirebaseApp <Create>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass17_0
	{
		public AppOptions options; //Field offset: 0x10
		public string name; //Field offset: 0x18

		public <>c__DisplayClass17_0() { }

		internal FirebaseApp <Create>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass58_0
	{
		public DependencyStatus status; //Field offset: 0x10

		public <>c__DisplayClass58_0() { }

		internal void <CheckDependencies>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass60_0
	{
		public Task task; //Field offset: 0x10

		public <>c__DisplayClass60_0() { }

		internal void <FixDependenciesAsync>b__0() { }

	}

	private sealed class CreateDelegate : MulticastDelegate
	{

		public CreateDelegate(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(AsyncCallback callback, object object) { }

		public override FirebaseApp EndInvoke(IAsyncResult result) { }

		public override FirebaseApp Invoke() { }

	}

	internal class EnableModuleParams
	{
		[CompilerGenerated]
		[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
		private string <CppModuleName>k__BackingField; //Field offset: 0x10
		[CompilerGenerated]
		[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
		private string <CSharpClassName>k__BackingField; //Field offset: 0x18
		[CompilerGenerated]
		[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
		private bool <AlwaysEnable>k__BackingField; //Field offset: 0x20

		public bool AlwaysEnable
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			 set { } //Length: 8
		}

		public string CppModuleName
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			 set { } //Length: 8
		}

		public string CSharpClassName
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			 set { } //Length: 8
		}

		public EnableModuleParams(string csharp, string cpp, bool always = false) { }

		[CompilerGenerated]
		public bool get_AlwaysEnable() { }

		[CompilerGenerated]
		public string get_CppModuleName() { }

		[CompilerGenerated]
		public string get_CSharpClassName() { }

		[CompilerGenerated]
		public void set_AlwaysEnable(bool value) { }

		[CompilerGenerated]
		public void set_CppModuleName(string value) { }

		[CompilerGenerated]
		public void set_CSharpClassName(string value) { }

	}

	internal static readonly object disposeLock; //Field offset: 0x0
	private const int CheckDependenciesPendingThread = -2; //Field offset: 0x0
	private const int CheckDependenciesNoThread = -1; //Field offset: 0x0
	private static Dictionary<String, FirebaseApp> nameToProxy; //Field offset: 0x8
	private static Dictionary<IntPtr, FirebaseApp> cPtrToProxy; //Field offset: 0x10
	private static bool AppUtilCallbacksInitialized; //Field offset: 0x18
	private static object AppUtilCallbacksLock; //Field offset: 0x20
	private static bool PreventOnAllAppsDestroyed; //Field offset: 0x28
	private static bool crashlyticsInitializationAttempted; //Field offset: 0x29
	private static bool userAgentRegistered; //Field offset: 0x2A
	private static int CheckDependenciesThread; //Field offset: 0x2C
	private static object CheckDependenciesThreadLock; //Field offset: 0x30
	private HandleRef swigCPtr; //Field offset: 0x10
	private bool swigCMemOwn; //Field offset: 0x20
	private string name; //Field offset: 0x28
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private EventHandler AppDisposed; //Field offset: 0x30
	private FirebaseAppPlatform appPlatform; //Field offset: 0x38

	internal event EventHandler AppDisposed
	{
		[CompilerGenerated]
		internal add { } //Length: 156
		[CompilerGenerated]
		internal remove { } //Length: 156
	}

	internal FirebaseAppPlatform AppPlatform
	{
		internal get { } //Length: 348
	}

	public static FirebaseApp DefaultInstance
	{
		 get { } //Length: 116
	}

	public static string DefaultName
	{
		 get { } //Length: 184
	}

	private bool IsDataCollectionDefaultEnabled
	{
		private get { } //Length: 4
		private set { } //Length: 4
	}

	public static LogLevel LogLevel
	{
		 get { } //Length: 76
		 set { } //Length: 84
	}

	public string Name
	{
		 get { } //Length: 72
	}

	internal string NameInternal
	{
		internal get { } //Length: 200
	}

	public AppOptions Options
	{
		 get { } //Length: 112
	}

	internal static SynchronizationContext ThreadSynchronizationContext
	{
		internal get { } //Length: 152
	}

	private static FirebaseApp() { }

	internal FirebaseApp(IntPtr cPtr, bool cMemoryOwn) { }

	[CompilerGenerated]
	internal void add_AppDisposed(EventHandler value) { }

	private void AddReference() { }

	internal static void AppSetDefaultConfigPath(string path) { }

	public static Task<DependencyStatus> CheckAndFixDependenciesAsync() { }

	private static DependencyStatus CheckDependencies() { }

	public static Task<DependencyStatus> CheckDependenciesAsync() { }

	private static DependencyStatus CheckDependenciesInternal() { }

	public static FirebaseApp Create(AppOptions options) { }

	public static FirebaseApp Create() { }

	public static FirebaseApp Create(AppOptions options, string name) { }

	private static FirebaseApp CreateAndTrack(CreateDelegate createDelegate, FirebaseApp existingProxy) { }

	internal static FirebaseApp CreateInternal() { }

	internal static FirebaseApp CreateInternal(AppOptionsInternal options) { }

	internal static FirebaseApp CreateInternal(AppOptionsInternal options, string name) { }

	public void Dispose(bool disposing) { }

	public override void Dispose() { }

	internal static void DisposeAllApps() { }

	protected virtual void Finalize() { }

	public static Task FixDependenciesAsync() { }

	internal FirebaseAppPlatform get_AppPlatform() { }

	public static FirebaseApp get_DefaultInstance() { }

	public static string get_DefaultName() { }

	private bool get_IsDataCollectionDefaultEnabled() { }

	public static LogLevel get_LogLevel() { }

	public string get_Name() { }

	internal string get_NameInternal() { }

	public AppOptions get_Options() { }

	internal static SynchronizationContext get_ThreadSynchronizationContext() { }

	internal static HandleRef getCPtr(FirebaseApp obj) { }

	public static FirebaseApp GetInstance(string name) { }

	internal static LogLevel GetLogLevelInternal() { }

	private static void InitializeAppUtilCallbacks() { }

	private static bool InitializeCrashlyticsIfPresent() { }

	private static bool IsCheckDependenciesRunning() { }

	internal bool IsDataCollectionDefaultEnabledInternal() { }

	internal static void LogHeartbeatInternal(FirebaseApp app) { }

	private static void OnAllAppsDestroyed() { }

	internal AppOptionsInternal options() { }

	internal static void RegisterLibrariesInternal(StringStringMap libraries) { }

	internal static void ReleaseReferenceInternal(FirebaseApp app) { }

	[CompilerGenerated]
	internal void remove_AppDisposed(EventHandler value) { }

	private void RemoveReference() { }

	private static void ResetDefaultAppCPtr() { }

	private void set_IsDataCollectionDefaultEnabled(bool value) { }

	public static void set_LogLevel(LogLevel value) { }

	private static void SetCheckDependenciesThread(int threadId) { }

	internal void SetDataCollectionDefaultEnabledInternal(bool enabled) { }

	internal static void SetLogLevelInternal(LogLevel level) { }

	internal static HandleRef swigRelease(FirebaseApp obj) { }

	private static void ThrowIfCheckDependenciesRunning() { }

	private void ThrowIfNull() { }

	internal static void TranslateDllNotFoundException(Action closureToExecute) { }

	internal static string UriToUrlString(Uri uri) { }

	internal static Uri UrlStringToUri(string urlString) { }

	internal static object WeakReferenceGetTarget(WeakReference weakReference) { }

}


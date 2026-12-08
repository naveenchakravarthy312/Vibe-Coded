namespace Firebase.RemoteConfig;

public sealed class FirebaseRemoteConfig
{
	[CompilerGenerated]
	private sealed class <EnsureInitializedAsync>d__23 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x10
		public AsyncTaskMethodBuilder<ConfigInfo> <>t__builder; //Field offset: 0x18
		public FirebaseRemoteConfig <>4__this; //Field offset: 0x30
		private ConfigInfoInternal <configInfoInternal>5__1; //Field offset: 0x38
		private ConfigInfoInternal <>s__2; //Field offset: 0x40
		private TaskAwaiter<ConfigInfoInternal> <>u__1; //Field offset: 0x48

		public <EnsureInitializedAsync>d__23() { }

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	private static readonly Dictionary<String, FirebaseRemoteConfig> remoteConfigByInstanceKey; //Field offset: 0x0
	private static ConfigUpdateDelegate configUpdateDelegate; //Field offset: 0x8
	private FirebaseRemoteConfigInternal remoteConfigInternal; //Field offset: 0x10
	private readonly FirebaseApp firebaseApp; //Field offset: 0x18
	private string instanceKey; //Field offset: 0x20
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private EventHandler<ConfigUpdateEventArgs> ConfigUpdateListenerImpl; //Field offset: 0x28

	private event EventHandler<ConfigUpdateEventArgs> ConfigUpdateListenerImpl
	{
		[CompilerGenerated]
		private add { } //Length: 176
		[CompilerGenerated]
		private remove { } //Length: 176
	}

	public event EventHandler<ConfigUpdateEventArgs> OnConfigUpdateListener
	{
		 add { } //Length: 168
		 remove { } //Length: 100
	}

	public IDictionary<String, ConfigValue> AllValues
	{
		 get { } //Length: 824
	}

	public FirebaseApp App
	{
		 get { } //Length: 8
	}

	public ConfigSettings ConfigSettings
	{
		 get { } //Length: 36
	}

	public static TimeSpan DefaultCacheExpiration
	{
		 get { } //Length: 96
	}

	public static FirebaseRemoteConfig DefaultInstance
	{
		 get { } //Length: 132
	}

	public static ulong DefaultTimeoutInMilliseconds
	{
		 get { } //Length: 4
	}

	public ConfigInfo Info
	{
		 get { } //Length: 120
	}

	public IEnumerable<String> Keys
	{
		 get { } //Length: 32
	}

	private static FirebaseRemoteConfig() { }

	private FirebaseRemoteConfig(FirebaseRemoteConfigInternal remoteConfig, FirebaseApp app) { }

	public Task<Boolean> ActivateAsync() { }

	[CompilerGenerated]
	private void add_ConfigUpdateListenerImpl(EventHandler<ConfigUpdateEventArgs> value) { }

	public void add_OnConfigUpdateListener(EventHandler<ConfigUpdateEventArgs> value) { }

	[MonoPInvokeCallback(typeof(ConfigUpdateDelegate))]
	private static void ConfigUpdateMethod(string appName, IntPtr configUpdatePtr, int error) { }

	private void Dispose() { }

	private static void DisposeObject(object objectToDispose) { }

	[AsyncStateMachine(typeof(<EnsureInitializedAsync>d__23))]
	[DebuggerStepThrough]
	public Task<ConfigInfo> EnsureInitializedAsync() { }

	public Task<Boolean> FetchAndActivateAsync() { }

	public Task FetchAsync(TimeSpan cacheExpiration) { }

	public Task FetchAsync() { }

	protected virtual void Finalize() { }

	private static FirebaseRemoteConfig FindByKey(string instanceKey) { }

	public IDictionary<String, ConfigValue> get_AllValues() { }

	public FirebaseApp get_App() { }

	public ConfigSettings get_ConfigSettings() { }

	public static TimeSpan get_DefaultCacheExpiration() { }

	public static FirebaseRemoteConfig get_DefaultInstance() { }

	public static ulong get_DefaultTimeoutInMilliseconds() { }

	public ConfigInfo get_Info() { }

	public IEnumerable<String> get_Keys() { }

	public static FirebaseRemoteConfig GetInstance(FirebaseApp app) { }

	public IEnumerable<String> GetKeysByPrefix(string prefix) { }

	public ConfigValue GetValue(string key) { }

	private void OnAppDisposed(object sender, EventArgs eventArgs) { }

	internal void OnConfigUpdate(ConfigUpdateInternal configUpdate, RemoteConfigError error) { }

	[CompilerGenerated]
	private void remove_ConfigUpdateListenerImpl(EventHandler<ConfigUpdateEventArgs> value) { }

	public void remove_OnConfigUpdateListener(EventHandler<ConfigUpdateEventArgs> value) { }

	public Task SetConfigSettingsAsync(ConfigSettings settings) { }

	public Task SetDefaultsAsync(IDictionary<String, Object> defaults) { }

	private void ThrowIfNull() { }

}


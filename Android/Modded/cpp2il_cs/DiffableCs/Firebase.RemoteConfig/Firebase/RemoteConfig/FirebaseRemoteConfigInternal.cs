namespace Firebase.RemoteConfig;

internal class FirebaseRemoteConfigInternal : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public FirebaseApp App
	{
		 get { } //Length: 264
	}

	internal string InstanceKey
	{
		internal get { } //Length: 28
	}

	internal FirebaseRemoteConfigInternal(IntPtr cPtr, bool cMemoryOwn) { }

	public Task<Boolean> ActivateAsync() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	public Task<ConfigInfoInternal> EnsureInitializedAsync() { }

	public Task<Boolean> FetchAndActivateAsync() { }

	public Task FetchAsync(ulong cacheExpirationInSeconds) { }

	public Task FetchAsync() { }

	protected virtual void Finalize() { }

	public FirebaseApp get_App() { }

	internal string get_InstanceKey() { }

	internal ConfigSettingsInternal GetConfigSettings() { }

	internal static HandleRef getCPtr(FirebaseRemoteConfigInternal obj) { }

	internal ConfigInfoInternal GetInfo() { }

	internal static FirebaseRemoteConfigInternal GetInstanceInternal(FirebaseApp app) { }

	public IEnumerable<String> GetKeys() { }

	public IEnumerable<String> GetKeysByPrefix(string prefix) { }

	internal ConfigValueInternal GetValueInternal(string key) { }

	internal static void ReleaseReferenceInternal(FirebaseRemoteConfigInternal rc) { }

	internal Task SetConfigSettingsAsync(ConfigSettingsInternal settings) { }

	internal Task SetDefaultsInternalAsync(StringStringMap default_dict) { }

	internal void SetSwigCMemOwn(bool ownership) { }

	internal static HandleRef swigRelease(FirebaseRemoteConfigInternal obj) { }

}


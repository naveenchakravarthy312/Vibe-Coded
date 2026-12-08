namespace Unity.Notifications.Android;

internal struct BundleJni
{
	private IntPtr containsKey; //Field offset: 0x0
	private IntPtr getBoolean; //Field offset: 0x8
	private IntPtr getInt; //Field offset: 0x10
	private IntPtr getLong; //Field offset: 0x18
	private IntPtr getString; //Field offset: 0x20
	private IntPtr putBoolean; //Field offset: 0x28
	private IntPtr putInt; //Field offset: 0x30
	private IntPtr putLong; //Field offset: 0x38
	private IntPtr putString; //Field offset: 0x40

	public void CollectJni() { }

	public bool ContainsKey(AndroidJavaObject bundle, AndroidJavaObject key) { }

	public bool GetBoolean(AndroidJavaObject bundle, AndroidJavaObject key, bool defaultValue) { }

	public bool GetBoolean(AndroidJavaObject bundle, string key, bool defaultValue) { }

	public int GetInt(AndroidJavaObject bundle, AndroidJavaObject key, int defaultValue) { }

	public long GetLong(AndroidJavaObject bundle, AndroidJavaObject key, long defaultValue) { }

	public string GetString(AndroidJavaObject bundle, AndroidJavaObject key) { }

	public string GetString(AndroidJavaObject bundle, string key) { }

	public void PutBoolean(AndroidJavaObject bundle, AndroidJavaObject key, bool value) { }

	public void PutInt(AndroidJavaObject bundle, AndroidJavaObject key, int value) { }

	public void PutLong(AndroidJavaObject bundle, AndroidJavaObject key, long value) { }

	public void PutString(AndroidJavaObject bundle, AndroidJavaObject key, string value) { }

}


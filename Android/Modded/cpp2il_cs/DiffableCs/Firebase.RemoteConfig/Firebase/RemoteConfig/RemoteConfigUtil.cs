namespace Firebase.RemoteConfig;

internal sealed class RemoteConfigUtil
{
	public sealed class ConfigUpdateDelegate : MulticastDelegate
	{

		public ConfigUpdateDelegate(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(string appName, IntPtr configUpdatePtr, int error, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(string appName, IntPtr configUpdatePtr, int error) { }

	}


	public static ulong kDefaultCacheExpiration
	{
		 get { } //Length: 192
	}

	public static ulong kDefaultTimeoutInMilliseconds
	{
		 get { } //Length: 192
	}

	public RemoteConfigUtil() { }

	internal static StringStringMap ConvertDictionaryToMap(IDictionary<String, Object> oldMap) { }

	public static void ExportFix() { }

	public static ulong get_kDefaultCacheExpiration() { }

	public static ulong get_kDefaultTimeoutInMilliseconds() { }

	internal static void SetConfigUpdateCallback(FirebaseRemoteConfigInternal rc, ConfigUpdateDelegate config_listener) { }

}


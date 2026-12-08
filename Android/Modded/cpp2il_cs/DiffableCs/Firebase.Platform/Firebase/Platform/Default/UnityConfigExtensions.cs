namespace Firebase.Platform.Default;

internal class UnityConfigExtensions : AppConfigExtensions
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Func<String> <>9__3_0; //Field offset: 0x8
		public static Func<String> <>9__4_0; //Field offset: 0x10

		private static <>c() { }

		public <>c() { }

		internal string <GetWriteablePath>b__3_0() { }

		internal string <SetEditorP12FileName>b__4_0() { }

	}

	private static UnityConfigExtensions _instance; //Field offset: 0x0

	public static IAppConfigExtensions DefaultInstance
	{
		 get { } //Length: 88
	}

	private static UnityConfigExtensions() { }

	public UnityConfigExtensions() { }

	public static IAppConfigExtensions get_DefaultInstance() { }

	public virtual string GetWriteablePath(IFirebaseAppPlatform app) { }

	public virtual void SetEditorP12FileName(IFirebaseAppPlatform app, string p12Filename) { }

}


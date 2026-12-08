namespace Firebase.Platform.Default;

internal class AppConfigExtensions : IAppConfigExtensions
{
	private enum ExtraStringState
	{
		DatabaseUrl = 0,
		P12FileName = 1,
		P12Password = 2,
		ServiceAccountEmail = 3,
		CertTxtFileName = 4,
		WebCertUpdateUrl = 5,
	}

	private static readonly Uri DefaultUpdateUrl; //Field offset: 0x0
	private static readonly string Default; //Field offset: 0x8
	private static readonly object Sync; //Field offset: 0x10
	private static AppConfigExtensions _instance; //Field offset: 0x18
	private static readonly Dictionary<Int32, Dictionary`2<String, String>> SStringState; //Field offset: 0x20

	public static IAppConfigExtensions Instance
	{
		 get { } //Length: 88
	}

	private static AppConfigExtensions() { }

	protected AppConfigExtensions() { }

	public static IAppConfigExtensions get_Instance() { }

	public override string GetCertPemFile(IFirebaseAppPlatform app) { }

	public override Uri GetCertUpdateUrl(IFirebaseAppPlatform app) { }

	public override string GetDatabaseUrl(IFirebaseAppPlatform app) { }

	public override string GetEditorP12FileName(IFirebaseAppPlatform app) { }

	public override string GetEditorP12Password(IFirebaseAppPlatform app) { }

	public override string GetEditorServiceAccountEmail(IFirebaseAppPlatform app) { }

	private static T GetState(IFirebaseAppPlatform app, int state, Dictionary<Int32, Dictionary`2<String, T>> store) { }

	public override string GetWriteablePath(IFirebaseAppPlatform app) { }

	public override void SetCertPemFile(IFirebaseAppPlatform app, string certName) { }

	public override void SetCertUpdateUrl(IFirebaseAppPlatform app, Uri certUrl) { }

	public override void SetDatabaseUrl(IFirebaseAppPlatform app, string databaseUrl) { }

	public override void SetEditorP12FileName(IFirebaseAppPlatform app, string p12Filename) { }

	public override void SetEditorP12Password(IFirebaseAppPlatform app, string p12Password) { }

	public override void SetEditorServiceAccountEmail(IFirebaseAppPlatform app, string email) { }

	private static void SetState(IFirebaseAppPlatform app, int state, T value, Dictionary<Int32, Dictionary`2<String, T>> store) { }

}


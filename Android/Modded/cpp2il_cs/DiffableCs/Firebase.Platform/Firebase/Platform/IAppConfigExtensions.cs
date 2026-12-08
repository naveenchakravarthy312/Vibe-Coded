namespace Firebase.Platform;

internal interface IAppConfigExtensions
{

	public string GetCertPemFile(IFirebaseAppPlatform app) { }

	public Uri GetCertUpdateUrl(IFirebaseAppPlatform app) { }

	public string GetDatabaseUrl(IFirebaseAppPlatform app) { }

	public string GetEditorP12FileName(IFirebaseAppPlatform app) { }

	public string GetEditorP12Password(IFirebaseAppPlatform app) { }

	public string GetEditorServiceAccountEmail(IFirebaseAppPlatform app) { }

	public string GetWriteablePath(IFirebaseAppPlatform app) { }

	public void SetCertPemFile(IFirebaseAppPlatform app, string certName) { }

	public void SetCertUpdateUrl(IFirebaseAppPlatform app, Uri certUrl) { }

	public void SetDatabaseUrl(IFirebaseAppPlatform app, string databaseUrl) { }

	public void SetEditorP12FileName(IFirebaseAppPlatform app, string p12Filename) { }

	public void SetEditorP12Password(IFirebaseAppPlatform app, string p12Password) { }

	public void SetEditorServiceAccountEmail(IFirebaseAppPlatform app, string email) { }

}


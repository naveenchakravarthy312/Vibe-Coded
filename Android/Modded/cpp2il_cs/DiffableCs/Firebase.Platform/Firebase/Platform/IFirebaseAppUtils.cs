namespace Firebase.Platform;

internal interface IFirebaseAppUtils
{

	public IFirebaseAppPlatform GetDefaultInstance() { }

	public string GetDefaultInstanceName() { }

	public PlatformLogLevel GetLogLevel() { }

	public void PollCallbacks() { }

	public void TranslateDllNotFoundException(Action action) { }

}


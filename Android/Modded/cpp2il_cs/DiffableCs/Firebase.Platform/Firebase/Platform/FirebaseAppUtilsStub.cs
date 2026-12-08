namespace Firebase.Platform;

internal class FirebaseAppUtilsStub : IFirebaseAppUtils
{
	private static FirebaseAppUtilsStub _instance; //Field offset: 0x0

	public static FirebaseAppUtilsStub Instance
	{
		 get { } //Length: 88
	}

	private static FirebaseAppUtilsStub() { }

	public FirebaseAppUtilsStub() { }

	public static FirebaseAppUtilsStub get_Instance() { }

	public override IFirebaseAppPlatform GetDefaultInstance() { }

	public override string GetDefaultInstanceName() { }

	public override PlatformLogLevel GetLogLevel() { }

	public override void PollCallbacks() { }

	public override void TranslateDllNotFoundException(Action action) { }

}


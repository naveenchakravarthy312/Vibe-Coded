namespace Firebase.Unity;

internal class UnityLoggingService : ILoggingService
{
	private static UnityLoggingService _instance; //Field offset: 0x0

	public static UnityLoggingService Instance
	{
		 get { } //Length: 88
	}

	private static UnityLoggingService() { }

	public UnityLoggingService() { }

	public static UnityLoggingService get_Instance() { }

	public override void LogMessage(PlatformLogLevel level, string message) { }

}


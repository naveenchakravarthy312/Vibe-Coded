namespace Firebase.Platform;

internal class DebugLogger : ILoggingService
{
	private static DebugLogger _instance; //Field offset: 0x0

	public static DebugLogger Instance
	{
		 get { } //Length: 88
	}

	private static DebugLogger() { }

	public DebugLogger() { }

	public static DebugLogger get_Instance() { }

	public override void LogMessage(PlatformLogLevel level, string message) { }

}


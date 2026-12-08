//Type is in global namespace

public class MaxSdkLogger
{
	private const string SdkTag = "AppLovin MAX"; //Field offset: 0x0
	public const string KeyVerboseLoggingEnabled = "com.applovin.verbose_logging_enabled"; //Field offset: 0x0

	public MaxSdkLogger() { }

	public static void D(string message) { }

	public static void E(string message) { }

	public static void LogException(Exception exception) { }

	public static void UserDebug(string message) { }

	public static void UserError(string message) { }

	public static void UserWarning(string message) { }

	public static void W(string message) { }

}


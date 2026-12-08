namespace UnityEngine.Purchasing;

[Extension]
internal static class LoggerExtensions
{
	private const string k_IAPLogTag = "InAppPurchasing"; //Field offset: 0x0
	private const string k_VerboseLoggingDefine = "ENABLE_UNITY_IN_APP_PURCHASING_VERBOSE_LOGGING"; //Field offset: 0x0

	[Extension]
	public static void LogIAP(ILogger logger, string message) { }

	[Conditional("ENABLE_UNITY_IN_APP_PURCHASING_VERBOSE_LOGGING")]
	[Extension]
	public static void LogIAPCallVerbose(ILogger logger, string message, string entityName, string callerName = "") { }

	[Extension]
	public static void LogIAPError(ILogger logger, string message) { }

	[Extension]
	public static void LogIAPException(ILogger logger, Exception exception) { }

	[Conditional("ENABLE_UNITY_IN_APP_PURCHASING_VERBOSE_LOGGING")]
	[Extension]
	public static void LogIAPVerbose(ILogger logger, string message) { }

	[Extension]
	public static void LogIAPWarning(ILogger logger, string message) { }

}


namespace Firebase.Analytics;

internal static class FirebaseAnalyticsInternal
{
	private static FirebaseApp app; //Field offset: 0x0

	private static FirebaseApp App
	{
		private get { } //Length: 88
	}

	private static FirebaseAnalyticsInternal() { }

	public static void ExportFix() { }

	private static FirebaseApp get_App() { }

	public static Task<String> GetAnalyticsInstanceIdAsync() { }

	public static Task<Int64> GetSessionIdAsync() { }

	public static void InitiateOnDeviceConversionMeasurementWithEmailAddress(string emailAddress) { }

	public static void InitiateOnDeviceConversionMeasurementWithHashedEmailAddress(CharVector hashedEmailAddress) { }

	public static void InitiateOnDeviceConversionMeasurementWithHashedPhoneNumber(CharVector hashedPhoneNumber) { }

	public static void InitiateOnDeviceConversionMeasurementWithPhoneNumber(string phoneNumber) { }

	public static void LogEvent(string name, string parameterName, int parameterValue) { }

	public static void LogEvent(string name, StringList parameterNames, VariantList parameterValues) { }

	public static void LogEvent(string name, string parameterName, long parameterValue) { }

	public static void LogEvent(string name, string parameterName, double parameterValue) { }

	public static void LogEvent(string name, string parameterName, string parameterValue) { }

	public static void LogEvent(string name) { }

	public static void ResetAnalyticsData() { }

	public static void SetAnalyticsCollectionEnabled(bool enabled) { }

	public static void SetConsentWithInts(IntIntMap settings) { }

	public static void SetSessionTimeoutDuration(long milliseconds) { }

	public static void SetUserId(string userId) { }

	public static void SetUserProperty(string name, string property) { }

}


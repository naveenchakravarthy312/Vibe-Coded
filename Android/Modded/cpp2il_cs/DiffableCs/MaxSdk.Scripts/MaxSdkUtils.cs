//Type is in global namespace

public static class MaxSdkUtils
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass27_0
	{
		public int piece; //Field offset: 0x10

		public <>c__DisplayClass27_0() { }

		internal int <CompareVersions>b__0(string version) { }

		internal int <CompareVersions>b__1(string version) { }

	}

	internal enum VersionComparisonResult
	{
		Lesser = -1,
		Equal = 0,
		Greater = 1,
	}

	private static readonly AndroidJavaClass MaxUnityPluginClass; //Field offset: 0x0

	private static MaxSdkUtils() { }

	public static VersionComparisonResult CompareVersions(string versionA, string versionB) { }

	public static float GetAdaptiveBannerHeight(float width = -1) { }

	public static Nullable<Boolean> GetAdditionalConsentStatus(int atpId) { }

	public static bool GetBoolFromDictionary(IDictionary<String, Object> dictionary, string key, bool defaultValue = false) { }

	private static Nullable<Boolean> GetConsentStatusValue(int consentStatus) { }

	public static Dictionary<String, Object> GetDictionaryFromDictionary(IDictionary<String, Object> dictionary, string key, Dictionary<String, Object> defaultValue = null) { }

	public static double GetDoubleFromDictionary(IDictionary<String, Object> dictionary, string key, int defaultValue = 0) { }

	public static float GetFloatFromDictionary(IDictionary<String, Object> dictionary, string key, float defaultValue = 0) { }

	public static int GetIntFromDictionary(IDictionary<String, Object> dictionary, string key, int defaultValue = 0) { }

	public static List<Object> GetListFromDictionary(IDictionary<String, Object> dictionary, string key, List<Object> defaultValue = null) { }

	public static long GetLongFromDictionary(IDictionary<String, Object> dictionary, string key, long defaultValue = 0) { }

	private static int GetPlatformSpecificAdditionalConsentStatus(int atpId) { }

	private static int GetPlatformSpecificPurposeConsentStatus(int purposeId) { }

	private static int GetPlatformSpecificSpecialFeatureOptInStatus(int specialFeatureId) { }

	private static int GetPlatformSpecificTcfConsentStatus(int vendorId) { }

	public static Nullable<Boolean> GetPurposeConsentStatus(int purposeId) { }

	public static float GetScreenDensity() { }

	public static Nullable<Boolean> GetSpecialFeatureOptInStatus(int specialFeatureId) { }

	public static string GetStringFromDictionary(IDictionary<String, Object> dictionary, string key, string defaultValue = "") { }

	public static Nullable<Boolean> GetTcfConsentStatus(int vendorId) { }

	public static string InvariantCultureToString(object obj) { }

	public static bool IsNullOrEmpty(T[] array) { }

	public static bool IsPhysicalDevice() { }

	public static bool IsTablet() { }

	public static bool IsValidString(string toCheck) { }

	public static bool IsVersionInRange(string currentVersion, string minVersion, string maxVersion) { }

	public static string ParseColor(Color color) { }

	public static List<T> PropsStringsToList(string str) { }

}


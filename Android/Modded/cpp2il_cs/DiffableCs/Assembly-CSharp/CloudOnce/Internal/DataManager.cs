namespace CloudOnce.Internal;

public static class DataManager
{
	public const string DevStringKey = "CloudOnceDevString"; //Field offset: 0x0
	private static Dictionary<String, IPersistent> s_cloudPrefs; //Field offset: 0x0
	private static GameData s_localGameData; //Field offset: 0x8
	private static bool s_isInitialized; //Field offset: 0x10

	public static Dictionary<String, IPersistent> CloudPrefs
	{
		 get { } //Length: 200
	}

	public static bool IsLocalDataDirty
	{
		 get { } //Length: 100
		 set { } //Length: 108
	}

	private static DataManager() { }

	public static String[] ClearStowawayVariablesFromGameData() { }

	public static void DeleteAllCloudVariables() { }

	private static void DeleteCloudData() { }

	public static bool DeleteCloudPref(string key) { }

	public static Dictionary<String, IPersistent> get_CloudPrefs() { }

	public static bool get_IsLocalDataDirty() { }

	public static bool GetBool(string key, bool defaultValue) { }

	public static Dictionary<String, CurrencyValue> GetCurrencyValues(string key) { }

	public static DateTime GetDateTime(string key, DateTime defaultValue) { }

	public static decimal GetDecimal(string key, decimal defaultValue) { }

	public static double GetDouble(string key, double defaultValue) { }

	public static float GetFloat(string key, float defaultValue) { }

	public static int GetInt(string key, int defaultValue) { }

	public static long GetLong(string key, long defaultValue) { }

	public static string GetString(string key, string defaultValue) { }

	public static uint GetUInt(string key, uint defaultValue) { }

	public static void InitDataManager() { }

	public static void LoadFromDisk() { }

	public static String[] MergeLocalDataWith(string otherData) { }

	public static void RefreshCloudValues() { }

	public static String[] ReplaceLocalDataWith(string otherData) { }

	public static String[] ResetAllData() { }

	public static bool ResetCloudPref(string key) { }

	public static void ResetSyncableCurrency(string key) { }

	public static void SaveToDisk() { }

	public static string SerializeLocalData() { }

	public static void set_IsLocalDataDirty(bool value) { }

	public static void SetBool(string key, bool value, PersistenceType persistenceType) { }

	public static void SetCurrencyValues(string key, Dictionary<String, CurrencyValue> currencyValues) { }

	public static void SetDateTime(string key, DateTime value, PersistenceType persistenceType) { }

	public static void SetDecimal(string key, decimal value, PersistenceType persistenceType) { }

	public static void SetDouble(string key, double value, PersistenceType persistenceType) { }

	public static void SetFloat(string key, float value, PersistenceType persistenceType) { }

	public static void SetInt(string key, int value, PersistenceType persistenceType) { }

	public static void SetLong(string key, long value, PersistenceType persistenceType) { }

	public static void SetString(string key, string value, PersistenceType persistenceType) { }

	public static void SetUInt(string key, uint value, PersistenceType persistenceType) { }

}


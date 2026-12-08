//Type is in global namespace

public static class ZPlayerPrefs
{
	public static bool useSecure; //Field offset: 0x0
	private const int Iterations = 555; //Field offset: 0x0
	private static string strPassword_old; //Field offset: 0x8
	private static string strPassword_new; //Field offset: 0x10
	private static string strSalt; //Field offset: 0x18
	private static bool hasSetPassword; //Field offset: 0x20

	private static ZPlayerPrefs() { }

	private static void CheckPasswordSet() { }

	private static string Decrypt(string strEncript, string password) { }

	private static string Decrypt_old(string strEncript, string password) { }

	public static void DeleteAll() { }

	public static void DeleteKey(string key) { }

	private static string Encrypt(string strPlain, string password) { }

	private static string Encrypt_old(string strPlain, string password) { }

	public static float GetFloat(string key, float defaultValue = 0, bool isDecrypt = true) { }

	public static float GetFloat_old(string key, float defaultValue = 0, bool isDecrypt = true) { }

	public static int GetInt(string key, int defaultValue = 0, bool isDecrypt = true) { }

	public static int GetInt_old(string key, int defaultValue = 0, bool isDecrypt = true) { }

	private static Byte[] GetIV() { }

	public static string GetRowString(string key, string defaultValue) { }

	public static string GetRowString(string key) { }

	public static string GetRowString_old(string key) { }

	public static string GetRowString_old(string key, string defaultValue) { }

	public static string GetString(string key) { }

	public static string GetString(string key, string defaultValue) { }

	public static string GetString_old(string key, string defaultValue) { }

	public static string GetString_old(string key) { }

	public static bool HasKey(string key) { }

	public static bool HasKey_old(string key) { }

	public static void Initialize(string oldPassword, string newSalt, string newPassword) { }

	public static void Save() { }

	public static void SetFloat(string key, float value) { }

	public static void SetInt(string key, int value) { }

	public static void SetString(string key, string value) { }

}


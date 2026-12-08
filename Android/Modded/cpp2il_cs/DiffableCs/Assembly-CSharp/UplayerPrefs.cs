//Type is in global namespace

public class UplayerPrefs : MonoBehaviour
{
	public static UplayerPrefs ins; //Field offset: 0x0

	public UplayerPrefs() { }

	private void Awake() { }

	public static void DeleteAll() { }

	public static void DeleteByKey(string key) { }

	public static float GetFloat(string key) { }

	public static int GetInt(string key) { }

	public static string GetString(string key) { }

	public static bool HasKey(string key) { }

	public static void SetFloat(string key, float value) { }

	public static void SetInt(string key, int value) { }

	public static void SetString(string key, string value) { }

}


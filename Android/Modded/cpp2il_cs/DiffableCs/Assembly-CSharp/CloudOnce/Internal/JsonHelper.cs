namespace CloudOnce.Internal;

public static class JsonHelper
{

	private static Dictionary<String, T> ConstructDictionaryOfType(JSONObject jsonObject) { }

	public static T Convert(JSONObject jsonObject) { }

	private static object Convert(JSONObject jsonObject, Type type) { }

	private static Dictionary<String, IJsonSerializable> ConvertToSerializable(Dictionary<String, T> dictionary) { }

	public static JSONObject ToJsonObject(Dictionary<String, T> serializableDictionary) { }

	public static JSONObject ToJsonObject(List<T> serializableList) { }

	private static Dictionary<String, Single> ToStringFloatDictionary(JSONObject jObject) { }

}


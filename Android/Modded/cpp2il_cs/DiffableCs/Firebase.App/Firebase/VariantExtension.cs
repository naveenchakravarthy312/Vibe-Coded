namespace Firebase;

[Extension]
internal static class VariantExtension
{
	public enum KeyOptions
	{
		UseObjectKeys = 0,
		UseStringKeys = 1,
	}

	private const KeyOptions DefaultKeyOptions = 0; //Field offset: 0x0

	[Extension]
	public static object ToObject(Variant variant) { }

	[Extension]
	public static object ToObject(Variant variant, KeyOptions options) { }

	[Extension]
	private static object ToObjectInternal(Variant variant, KeyOptions options) { }

	[Extension]
	public static IDictionary<String, Object> ToStringVariantMap(VariantVariantMap originalMap) { }

	[Extension]
	public static IDictionary<String, Object> ToStringVariantMap(VariantVariantMap originalMap, KeyOptions options) { }

}


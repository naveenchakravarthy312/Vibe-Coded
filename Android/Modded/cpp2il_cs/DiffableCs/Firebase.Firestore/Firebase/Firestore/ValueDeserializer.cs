namespace Firebase.Firestore;

internal static class ValueDeserializer
{

	internal static object Deserialize(DeserializationContext context, FieldValueProxy value, Type targetType) { }

	internal static object DeserializeMap(DeserializationContext context, FieldValueProxy mapValue, Type targetType) { }

	private static Type GetTargetType(FieldValueProxy value) { }

}


namespace Firebase.Firestore.Converters;

internal static class CustomConverter
{
	private static readonly MethodInfo _method; //Field offset: 0x0

	private static CustomConverter() { }

	internal static IFirestoreInternalConverter CreateInstance(FirestoreConverter<T> wrappedConverter) { }

	internal static IFirestoreInternalConverter ForConverterType(Type converterType, Type targetType) { }

}


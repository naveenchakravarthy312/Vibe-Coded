namespace Firebase.Firestore.Converters;

internal sealed class ArrayConverter : EnumerableConverterBase
{
	private readonly Type _elementType; //Field offset: 0x18

	internal ArrayConverter(Type elementType) { }

	protected virtual object DeserializeArray(DeserializationContext context, FieldValueProxy arrayValue) { }

}


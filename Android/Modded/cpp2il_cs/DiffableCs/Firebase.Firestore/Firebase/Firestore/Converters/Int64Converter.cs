namespace Firebase.Firestore.Converters;

internal sealed class Int64Converter : IntegerConverterBase
{

	internal Int64Converter() { }

	protected virtual object DeserializeInteger(DeserializationContext context, long value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


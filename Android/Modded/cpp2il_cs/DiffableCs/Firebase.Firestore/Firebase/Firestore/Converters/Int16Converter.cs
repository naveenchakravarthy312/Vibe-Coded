namespace Firebase.Firestore.Converters;

internal sealed class Int16Converter : IntegerConverterBase
{

	internal Int16Converter() { }

	protected virtual object DeserializeInteger(DeserializationContext context, long value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


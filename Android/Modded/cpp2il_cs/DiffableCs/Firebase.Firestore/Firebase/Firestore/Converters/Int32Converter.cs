namespace Firebase.Firestore.Converters;

internal sealed class Int32Converter : IntegerConverterBase
{

	internal Int32Converter() { }

	protected virtual object DeserializeInteger(DeserializationContext context, long value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


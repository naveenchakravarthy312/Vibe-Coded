namespace Firebase.Firestore.Converters;

internal sealed class UInt32Converter : IntegerConverterBase
{

	internal UInt32Converter() { }

	protected virtual object DeserializeInteger(DeserializationContext context, long value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


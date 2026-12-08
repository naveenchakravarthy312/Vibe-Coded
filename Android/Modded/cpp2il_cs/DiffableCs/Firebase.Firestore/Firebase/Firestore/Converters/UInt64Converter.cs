namespace Firebase.Firestore.Converters;

internal sealed class UInt64Converter : IntegerConverterBase
{

	internal UInt64Converter() { }

	protected virtual object DeserializeInteger(DeserializationContext context, long value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


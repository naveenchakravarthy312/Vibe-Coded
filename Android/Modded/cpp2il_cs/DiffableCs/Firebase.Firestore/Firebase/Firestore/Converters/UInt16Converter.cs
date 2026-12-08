namespace Firebase.Firestore.Converters;

internal sealed class UInt16Converter : IntegerConverterBase
{

	internal UInt16Converter() { }

	protected virtual object DeserializeInteger(DeserializationContext context, long value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


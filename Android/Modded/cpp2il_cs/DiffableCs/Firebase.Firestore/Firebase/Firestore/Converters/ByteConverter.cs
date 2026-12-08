namespace Firebase.Firestore.Converters;

internal sealed class ByteConverter : IntegerConverterBase
{

	internal ByteConverter() { }

	protected virtual object DeserializeInteger(DeserializationContext context, long value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


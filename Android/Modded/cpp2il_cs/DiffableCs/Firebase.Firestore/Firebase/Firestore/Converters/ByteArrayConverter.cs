namespace Firebase.Firestore.Converters;

internal sealed class ByteArrayConverter : ConverterBase
{

	internal ByteArrayConverter() { }

	protected virtual object DeserializeBytes(DeserializationContext context, Byte[] value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


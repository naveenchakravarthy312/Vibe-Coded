namespace Firebase.Firestore.Converters;

internal sealed class BlobConverter : ConverterBase
{

	internal BlobConverter() { }

	protected virtual object DeserializeBytes(DeserializationContext context, Byte[] value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


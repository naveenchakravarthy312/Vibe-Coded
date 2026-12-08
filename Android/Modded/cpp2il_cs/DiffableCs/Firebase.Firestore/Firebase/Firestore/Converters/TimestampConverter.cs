namespace Firebase.Firestore.Converters;

internal sealed class TimestampConverter : ConverterBase
{

	internal TimestampConverter() { }

	protected virtual object DeserializeTimestamp(DeserializationContext context, Timestamp value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


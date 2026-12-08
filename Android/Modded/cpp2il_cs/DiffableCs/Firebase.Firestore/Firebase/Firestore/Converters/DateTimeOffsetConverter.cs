namespace Firebase.Firestore.Converters;

internal sealed class DateTimeOffsetConverter : ConverterBase
{

	internal DateTimeOffsetConverter() { }

	protected virtual object DeserializeTimestamp(DeserializationContext context, Timestamp value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


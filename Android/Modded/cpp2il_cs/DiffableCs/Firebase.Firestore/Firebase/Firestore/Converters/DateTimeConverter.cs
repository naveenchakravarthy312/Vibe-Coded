namespace Firebase.Firestore.Converters;

internal sealed class DateTimeConverter : ConverterBase
{

	internal DateTimeConverter() { }

	protected virtual object DeserializeTimestamp(DeserializationContext context, Timestamp value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


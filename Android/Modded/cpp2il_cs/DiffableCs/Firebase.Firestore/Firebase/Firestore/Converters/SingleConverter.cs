namespace Firebase.Firestore.Converters;

internal sealed class SingleConverter : ConverterBase
{

	internal SingleConverter() { }

	protected virtual object DeserializeDouble(DeserializationContext context, double value) { }

	protected virtual object DeserializeInteger(DeserializationContext context, long value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


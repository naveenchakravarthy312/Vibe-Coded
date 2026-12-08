namespace Firebase.Firestore.Converters;

internal sealed class BooleanConverter : ConverterBase
{

	internal BooleanConverter() { }

	protected virtual object DeserializeBoolean(DeserializationContext context, bool value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


namespace Firebase.Firestore.Converters;

internal sealed class StringConverter : ConverterBase
{

	internal StringConverter() { }

	protected virtual object DeserializeString(DeserializationContext context, string value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


namespace Firebase.Firestore.Converters;

internal sealed class FieldValueProxyConverter : ConverterBase
{

	internal FieldValueProxyConverter() { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


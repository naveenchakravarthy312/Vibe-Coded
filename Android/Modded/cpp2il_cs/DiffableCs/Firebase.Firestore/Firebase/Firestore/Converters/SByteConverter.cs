namespace Firebase.Firestore.Converters;

internal sealed class SByteConverter : IntegerConverterBase
{

	internal SByteConverter() { }

	protected virtual object DeserializeInteger(DeserializationContext context, long value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


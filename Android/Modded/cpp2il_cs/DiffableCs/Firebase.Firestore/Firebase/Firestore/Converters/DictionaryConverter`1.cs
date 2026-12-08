namespace Firebase.Firestore.Converters;

internal sealed class DictionaryConverter : MapConverterBase
{
	private readonly Type _concreteType; //Field offset: 0x0

	internal DictionaryConverter`1(Type targetType) { }

	public virtual object DeserializeMap(DeserializationContext context, FieldValueProxy mapValue) { }

	public virtual void SerializeMap(SerializationContext context, object value, IDictionary<String, FieldValueProxy> map) { }

}


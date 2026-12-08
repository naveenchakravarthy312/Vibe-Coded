namespace Firebase.Firestore.Converters;

internal sealed class AnonymousTypeConverter : MapConverterBase
{
	private readonly IList<PropertyInfo> _properties; //Field offset: 0x18

	internal AnonymousTypeConverter(Type targetType) { }

	public virtual void SerializeMap(SerializationContext context, object value, IDictionary<String, FieldValueProxy> map) { }

}


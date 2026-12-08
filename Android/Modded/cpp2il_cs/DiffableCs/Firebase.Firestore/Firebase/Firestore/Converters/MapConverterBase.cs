namespace Firebase.Firestore.Converters;

internal abstract class MapConverterBase : ConverterBase
{

	internal MapConverterBase(Type targetType) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


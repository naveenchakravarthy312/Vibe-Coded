namespace Firebase.Firestore.Converters;

internal abstract class EnumerableConverterBase : ConverterBase
{

	internal EnumerableConverterBase(Type targetType) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


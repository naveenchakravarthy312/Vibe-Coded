namespace Firebase.Firestore.Converters;

internal sealed class EnumConverter : ConverterBase
{
	private readonly TypeCode _typeCode; //Field offset: 0x18

	internal EnumConverter(Type targetType) { }

	protected virtual object DeserializeInteger(DeserializationContext context, long value) { }

	private long EnumToInt64(object value) { }

	private object Int64ToEnumBaseType(long value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


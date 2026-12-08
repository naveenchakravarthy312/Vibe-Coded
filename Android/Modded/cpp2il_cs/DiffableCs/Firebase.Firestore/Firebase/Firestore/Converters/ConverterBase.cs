namespace Firebase.Firestore.Converters;

internal abstract class ConverterBase : IFirestoreInternalConverter
{
	protected readonly Type TargetType; //Field offset: 0x10

	protected ConverterBase(Type targetType) { }

	internal static Byte[] ConvertFromProxyBlob(FieldValueProxy internalValue) { }

	internal static FieldValueProxy ConvertToProxyArray(IList<FieldValueProxy> list) { }

	internal static FieldValueProxy ConvertToProxyBlob(Byte[] value) { }

	internal static FieldValueProxy ConvertToProxyMap(IDictionary<String, FieldValueProxy> map) { }

	protected override object DeserializeArray(DeserializationContext context, FieldValueProxy arrayValue) { }

	protected override object DeserializeBoolean(DeserializationContext context, bool value) { }

	protected override object DeserializeBytes(DeserializationContext context, Byte[] value) { }

	protected override object DeserializeDouble(DeserializationContext context, double value) { }

	protected override object DeserializeGeoPoint(DeserializationContext context, GeoPoint value) { }

	protected override object DeserializeInteger(DeserializationContext context, long value) { }

	public override object DeserializeMap(DeserializationContext context, FieldValueProxy mapValue) { }

	protected override object DeserializeReference(DeserializationContext context, DocumentReference value) { }

	protected override object DeserializeString(DeserializationContext context, string value) { }

	protected override object DeserializeTimestamp(DeserializationContext context, Timestamp value) { }

	public override object DeserializeValue(DeserializationContext context, FieldValueProxy value) { }

	public abstract FieldValueProxy Serialize(SerializationContext context, object value) { }

	public override void SerializeMap(SerializationContext context, object value, IDictionary<String, FieldValueProxy> map) { }

}


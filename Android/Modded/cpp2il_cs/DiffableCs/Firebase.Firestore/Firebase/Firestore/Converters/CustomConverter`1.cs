namespace Firebase.Firestore.Converters;

internal sealed class CustomConverter : IFirestoreInternalConverter
{
	private readonly FirestoreConverter<T> _wrappedConverter; //Field offset: 0x0

	internal CustomConverter`1(FirestoreConverter<T> wrappedConverter) { }

	public override object DeserializeMap(DeserializationContext context, FieldValueProxy mapValue) { }

	public override object DeserializeValue(DeserializationContext context, FieldValueProxy value) { }

	public override FieldValueProxy Serialize(SerializationContext context, object value) { }

	public override void SerializeMap(SerializationContext context, object value, IDictionary<String, FieldValueProxy> map) { }

}


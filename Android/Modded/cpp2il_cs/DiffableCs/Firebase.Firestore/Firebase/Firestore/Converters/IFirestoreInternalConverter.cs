namespace Firebase.Firestore.Converters;

internal interface IFirestoreInternalConverter
{

	public object DeserializeMap(DeserializationContext context, FieldValueProxy mapValue) { }

	public object DeserializeValue(DeserializationContext context, FieldValueProxy value) { }

	public FieldValueProxy Serialize(SerializationContext context, object value) { }

	public void SerializeMap(SerializationContext context, object value, IDictionary<String, FieldValueProxy> map) { }

}


namespace Firebase.Firestore.Converters;

internal sealed class GeoPointConverter : ConverterBase
{

	internal GeoPointConverter() { }

	protected virtual object DeserializeGeoPoint(DeserializationContext context, GeoPoint value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


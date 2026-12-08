namespace Firebase.Firestore.Converters;

internal sealed class DocumentReferenceConverter : ConverterBase
{

	internal DocumentReferenceConverter() { }

	protected virtual object DeserializeReference(DeserializationContext context, DocumentReference value) { }

	public virtual FieldValueProxy Serialize(SerializationContext context, object value) { }

}


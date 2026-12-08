namespace Firebase.Firestore;

public sealed class WriteBatch
{
	private readonly WriteBatchProxy _proxy; //Field offset: 0x10

	internal WriteBatch(WriteBatchProxy proxy) { }

	public Task CommitAsync() { }

	private FieldValueProxy ConvertToFieldValue(IDictionary<String, Object> updates) { }

	public WriteBatch Delete(DocumentReference documentReference) { }

	public WriteBatch Set(DocumentReference documentReference, object documentData, SetOptions options = null) { }

	public WriteBatch Update(DocumentReference documentReference, IDictionary<String, Object> updates) { }

	public WriteBatch Update(DocumentReference documentReference, string field, object value) { }

	public WriteBatch Update(DocumentReference documentReference, IDictionary<FieldPath, Object> updates) { }

}


namespace Firebase.Firestore;

public sealed class Transaction
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass5_0
	{
		public Transaction <>4__this; //Field offset: 0x10
		public DocumentReference documentReference; //Field offset: 0x18

		public <>c__DisplayClass5_0() { }

		internal DocumentSnapshot <GetSnapshotAsync>b__0() { }

	}

	private readonly TransactionCallbackProxy _proxy; //Field offset: 0x10
	private readonly FirebaseFirestore _firestore; //Field offset: 0x18

	public FirebaseFirestore Firestore
	{
		 get { } //Length: 8
	}

	internal Transaction(TransactionCallbackProxy proxy, FirebaseFirestore firestore) { }

	public void Delete(DocumentReference documentReference) { }

	public FirebaseFirestore get_Firestore() { }

	public Task<DocumentSnapshot> GetSnapshotAsync(DocumentReference documentReference) { }

	public void Set(DocumentReference documentReference, object documentData, SetOptions options = null) { }

	public void Update(DocumentReference documentReference, IDictionary<String, Object> updates) { }

	public void Update(DocumentReference documentReference, string field, object value) { }

	public void Update(DocumentReference documentReference, IDictionary<FieldPath, Object> updates) { }

}


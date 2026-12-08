namespace Firebase.Firestore;

[DefaultMember("Item")]
public sealed class QuerySnapshot : IEnumerable<DocumentSnapshot>, IEnumerable
{
	private readonly QuerySnapshotProxy _proxy; //Field offset: 0x10
	private readonly FirebaseFirestore _firestore; //Field offset: 0x18
	private DocumentSnapshot[] _documentsCached; //Field offset: 0x20

	public int Count
	{
		 get { } //Length: 160
	}

	public IEnumerable<DocumentSnapshot> Documents
	{
		 get { } //Length: 24
	}

	public DocumentSnapshot Item
	{
		 get { } //Length: 140
	}

	public SnapshotMetadata Metadata
	{
		 get { } //Length: 36
	}

	public Query Query
	{
		 get { } //Length: 128
	}

	internal QuerySnapshot(QuerySnapshotProxy proxy, FirebaseFirestore firestore) { }

	public virtual bool Equals(object obj) { }

	public bool Equals(QuerySnapshot other) { }

	public int get_Count() { }

	public IEnumerable<DocumentSnapshot> get_Documents() { }

	public DocumentSnapshot get_Item(int index) { }

	public SnapshotMetadata get_Metadata() { }

	public Query get_Query() { }

	public IEnumerable<DocumentChange> GetChanges() { }

	public IEnumerable<DocumentChange> GetChanges(MetadataChanges metadataChanges) { }

	public override IEnumerator<DocumentSnapshot> GetEnumerator() { }

	public virtual int GetHashCode() { }

	private void LoadDocumentsCached() { }

	private override IEnumerator System.Collections.IEnumerable.GetEnumerator() { }

}


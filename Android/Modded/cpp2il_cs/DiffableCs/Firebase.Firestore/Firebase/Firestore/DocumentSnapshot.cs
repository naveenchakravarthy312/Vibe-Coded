namespace Firebase.Firestore;

public sealed class DocumentSnapshot
{
	private readonly DocumentSnapshotProxy _proxy; //Field offset: 0x10
	private readonly FirebaseFirestore _firestore; //Field offset: 0x18

	public bool Exists
	{
		 get { } //Length: 28
	}

	public string Id
	{
		 get { } //Length: 28
	}

	public SnapshotMetadata Metadata
	{
		 get { } //Length: 36
	}

	internal DocumentSnapshotProxy Proxy
	{
		internal get { } //Length: 8
	}

	public DocumentReference Reference
	{
		 get { } //Length: 128
	}

	internal DocumentSnapshot(DocumentSnapshotProxy proxy, FirebaseFirestore firestore) { }

	public bool ContainsField(FieldPath path) { }

	public bool ContainsField(string path) { }

	public T ConvertTo(ServerTimestampBehavior serverTimestampBehavior = 0) { }

	public virtual bool Equals(object obj) { }

	public bool Equals(DocumentSnapshot other) { }

	public bool get_Exists() { }

	public string get_Id() { }

	public SnapshotMetadata get_Metadata() { }

	internal DocumentSnapshotProxy get_Proxy() { }

	public DocumentReference get_Reference() { }

	public virtual int GetHashCode() { }

	public T GetValue(FieldPath path, ServerTimestampBehavior serverTimestampBehavior = 0) { }

	public T GetValue(string path, ServerTimestampBehavior serverTimestampBehavior = 0) { }

	public Dictionary<String, Object> ToDictionary(ServerTimestampBehavior serverTimestampBehavior = 0) { }

	public bool TryGetValue(string path, out T value, ServerTimestampBehavior serverTimestampBehavior = 0) { }

	public bool TryGetValue(FieldPath path, out T value, ServerTimestampBehavior serverTimestampBehavior = 0) { }

}


namespace Firebase.Firestore;

public sealed class CollectionReference : Query, IEquatable<CollectionReference>
{

	public string Id
	{
		 get { } //Length: 36
	}

	public DocumentReference Parent
	{
		 get { } //Length: 152
	}

	public string Path
	{
		 get { } //Length: 36
	}

	private CollectionReferenceProxy Proxy
	{
		private get { } //Length: 120
	}

	internal CollectionReference(CollectionReferenceProxy proxy, FirebaseFirestore firestore) { }

	public Task<DocumentReference> AddAsync(object documentData) { }

	public DocumentReference Document() { }

	public DocumentReference Document(string path) { }

	public virtual bool Equals(object obj) { }

	public override bool Equals(CollectionReference other) { }

	public string get_Id() { }

	public DocumentReference get_Parent() { }

	public string get_Path() { }

	private CollectionReferenceProxy get_Proxy() { }

	public virtual int GetHashCode() { }

	public virtual string ToString() { }

}


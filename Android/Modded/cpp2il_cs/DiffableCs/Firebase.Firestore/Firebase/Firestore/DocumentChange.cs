namespace Firebase.Firestore;

public sealed class DocumentChange
{
	internal enum Type
	{
		Added = 0,
		Modified = 1,
		Removed = 2,
	}

	private readonly DocumentChangeProxy _proxy; //Field offset: 0x10
	private readonly FirebaseFirestore _firestore; //Field offset: 0x18

	public Type ChangeType
	{
		 get { } //Length: 36
	}

	public DocumentSnapshot Document
	{
		 get { } //Length: 128
	}

	public int NewIndex
	{
		 get { } //Length: 164
	}

	public int OldIndex
	{
		 get { } //Length: 164
	}

	internal DocumentChange(DocumentChangeProxy proxy, FirebaseFirestore firestore) { }

	public virtual bool Equals(object obj) { }

	public bool Equals(DocumentChange other) { }

	public Type get_ChangeType() { }

	public DocumentSnapshot get_Document() { }

	public int get_NewIndex() { }

	public int get_OldIndex() { }

	public virtual int GetHashCode() { }

}


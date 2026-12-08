namespace Firebase.Firestore;

public sealed class AggregateQuerySnapshot
{
	private readonly AggregateQuerySnapshotProxy _proxy; //Field offset: 0x10
	private readonly FirebaseFirestore _firestore; //Field offset: 0x18

	public long Count
	{
		 get { } //Length: 28
	}

	public AggregateQuery Query
	{
		 get { } //Length: 128
	}

	internal AggregateQuerySnapshot(AggregateQuerySnapshotProxy proxy, FirebaseFirestore firestore) { }

	public virtual bool Equals(object obj) { }

	public bool Equals(AggregateQuerySnapshot other) { }

	public long get_Count() { }

	public AggregateQuery get_Query() { }

	public virtual int GetHashCode() { }

}


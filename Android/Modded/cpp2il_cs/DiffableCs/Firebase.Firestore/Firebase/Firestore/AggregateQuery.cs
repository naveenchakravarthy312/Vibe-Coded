namespace Firebase.Firestore;

public sealed class AggregateQuery
{
	private readonly AggregateQueryProxy _proxy; //Field offset: 0x10
	private readonly FirebaseFirestore _firestore; //Field offset: 0x18

	public Query Query
	{
		 get { } //Length: 128
	}

	internal AggregateQuery(AggregateQueryProxy proxy, FirebaseFirestore firestore) { }

	[CompilerGenerated]
	private AggregateQuerySnapshot <GetSnapshotAsync>b__5_0(AggregateQuerySnapshotProxy taskResult) { }

	public virtual bool Equals(object obj) { }

	public bool Equals(AggregateQuery other) { }

	public Query get_Query() { }

	public virtual int GetHashCode() { }

	public Task<AggregateQuerySnapshot> GetSnapshotAsync(AggregateSource source) { }

}


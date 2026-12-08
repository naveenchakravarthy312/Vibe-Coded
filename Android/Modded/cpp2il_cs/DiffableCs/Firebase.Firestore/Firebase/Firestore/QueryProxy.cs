namespace Firebase.Firestore;

internal class QueryProxy : IDisposable
{
	internal enum Direction
	{
		Ascending = 0,
		Descending = 1,
	}

	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal QueryProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public override AggregateQueryProxy Count() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	public override QueryProxy EndAt(DocumentSnapshotProxy snapshot) { }

	public override QueryProxy EndBefore(DocumentSnapshotProxy snapshot) { }

	protected virtual void Finalize() { }

	public override Task<QuerySnapshotProxy> GetAsync(SourceProxy source) { }

	public override Task<QuerySnapshotProxy> GetAsync() { }

	internal static HandleRef getCPtr(QueryProxy obj) { }

	public override QueryProxy Limit(int limit) { }

	public override QueryProxy LimitToLast(int limit) { }

	public override QueryProxy OrderBy(FieldPathProxy field) { }

	public override QueryProxy OrderBy(FieldPathProxy field, Direction direction) { }

	public override QueryProxy OrderBy(string field) { }

	public override QueryProxy OrderBy(string field, Direction direction) { }

	public override QueryProxy StartAfter(DocumentSnapshotProxy snapshot) { }

	public override QueryProxy StartAt(DocumentSnapshotProxy snapshot) { }

	internal static HandleRef swigRelease(QueryProxy obj) { }

	public override QueryProxy Where(FilterProxy filter) { }

	public override QueryProxy WhereArrayContains(FieldPathProxy field, FieldValueProxy value) { }

	public override QueryProxy WhereArrayContains(string field, FieldValueProxy value) { }

	public override QueryProxy WhereEqualTo(FieldPathProxy field, FieldValueProxy value) { }

	public override QueryProxy WhereEqualTo(string field, FieldValueProxy value) { }

	public override QueryProxy WhereGreaterThan(FieldPathProxy field, FieldValueProxy value) { }

	public override QueryProxy WhereGreaterThan(string field, FieldValueProxy value) { }

	public override QueryProxy WhereGreaterThanOrEqualTo(FieldPathProxy field, FieldValueProxy value) { }

	public override QueryProxy WhereGreaterThanOrEqualTo(string field, FieldValueProxy value) { }

	public override QueryProxy WhereLessThan(FieldPathProxy field, FieldValueProxy value) { }

	public override QueryProxy WhereLessThan(string field, FieldValueProxy value) { }

	public override QueryProxy WhereLessThanOrEqualTo(FieldPathProxy field, FieldValueProxy value) { }

	public override QueryProxy WhereLessThanOrEqualTo(string field, FieldValueProxy value) { }

	public override QueryProxy WhereNotEqualTo(FieldPathProxy field, FieldValueProxy value) { }

	public override QueryProxy WhereNotEqualTo(string field, FieldValueProxy value) { }

}


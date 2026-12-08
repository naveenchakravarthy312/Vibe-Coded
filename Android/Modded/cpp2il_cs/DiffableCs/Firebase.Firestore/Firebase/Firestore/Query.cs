namespace Firebase.Firestore;

public class Query
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass45_0
	{
		public TaskCompletionSource<Object> tcs; //Field offset: 0x10
		public Action<QuerySnapshot> callback; //Field offset: 0x18
		public Query <>4__this; //Field offset: 0x20

		public <>c__DisplayClass45_0() { }

		internal void <Listen>b__0(QuerySnapshotProxy snapshotProxy, FirestoreError errorCode, string errorMessage) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass45_1
	{
		public QuerySnapshotProxy snapshotProxy; //Field offset: 0x10
		public <>c__DisplayClass45_0 CS$<>8__locals1; //Field offset: 0x18

		public <>c__DisplayClass45_1() { }

		internal object <Listen>b__1() { }

	}

	public sealed class ListenerDelegate : MulticastDelegate
	{

		public ListenerDelegate(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(int callbackId, IntPtr snapshotPtr, FirestoreError errorCode, string errorMessage, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(int callbackId, IntPtr snapshotPtr, FirestoreError errorCode, string errorMessage) { }

	}

	private static ListenerRegistrationMap<Action`3<QuerySnapshotProxy, FirestoreError, String>> snapshotListenerCallbacks; //Field offset: 0x0
	private static ListenerDelegate querySnapshotsHandler; //Field offset: 0x8
	internal readonly QueryProxy _proxy; //Field offset: 0x10
	private readonly FirebaseFirestore _firestore; //Field offset: 0x18

	public AggregateQuery Count
	{
		 get { } //Length: 128
	}

	public FirebaseFirestore Firestore
	{
		 get { } //Length: 8
	}

	private static Query() { }

	internal Query(QueryProxy proxy, FirebaseFirestore firestore) { }

	[CompilerGenerated]
	private QuerySnapshot <GetSnapshotAsync>b__43_0(QuerySnapshotProxy taskResult) { }

	internal static void ClearCallbacksForOwner(FirebaseFirestore owner) { }

	public Query EndAt(Object[] fieldValues) { }

	public Query EndAt(DocumentSnapshot snapshot) { }

	public Query EndBefore(Object[] fieldValues) { }

	public Query EndBefore(DocumentSnapshot snapshot) { }

	public bool Equals(Query other) { }

	public virtual bool Equals(object obj) { }

	public AggregateQuery get_Count() { }

	public FirebaseFirestore get_Firestore() { }

	public virtual int GetHashCode() { }

	public Task<QuerySnapshot> GetSnapshotAsync(Source source = 0) { }

	public Query Limit(int limit) { }

	public Query LimitToLast(int limit) { }

	public ListenerRegistration Listen(MetadataChanges metadataChanges, Action<QuerySnapshot> callback) { }

	public ListenerRegistration Listen(Action<QuerySnapshot> callback) { }

	public Query OrderBy(FieldPath fieldPath) { }

	public Query OrderBy(string fieldPath) { }

	public Query OrderByDescending(string fieldPath) { }

	public Query OrderByDescending(FieldPath fieldPath) { }

	[MonoPInvokeCallback(typeof(ListenerDelegate))]
	private static void QuerySnapshotsHandler(int callbackId, IntPtr snapshotPtr, FirestoreError errorCode, string errorMessage) { }

	public Query StartAfter(DocumentSnapshot snapshot) { }

	public Query StartAfter(Object[] fieldValues) { }

	public Query StartAt(Object[] fieldValues) { }

	public Query StartAt(DocumentSnapshot snapshot) { }

	public Query Where(Filter filter) { }

	public Query WhereArrayContains(string fieldPath, object value) { }

	public Query WhereArrayContains(FieldPath fieldPath, object value) { }

	public Query WhereArrayContainsAny(FieldPath fieldPath, IEnumerable<Object> values) { }

	public Query WhereArrayContainsAny(string fieldPath, IEnumerable<Object> values) { }

	public Query WhereEqualTo(FieldPath fieldPath, object value) { }

	public Query WhereEqualTo(string fieldPath, object value) { }

	public Query WhereGreaterThan(string fieldPath, object value) { }

	public Query WhereGreaterThan(FieldPath fieldPath, object value) { }

	public Query WhereGreaterThanOrEqualTo(string fieldPath, object value) { }

	public Query WhereGreaterThanOrEqualTo(FieldPath fieldPath, object value) { }

	public Query WhereIn(string fieldPath, IEnumerable<Object> values) { }

	public Query WhereIn(FieldPath fieldPath, IEnumerable<Object> values) { }

	public Query WhereLessThan(FieldPath fieldPath, object value) { }

	public Query WhereLessThan(string fieldPath, object value) { }

	public Query WhereLessThanOrEqualTo(FieldPath fieldPath, object value) { }

	public Query WhereLessThanOrEqualTo(string fieldPath, object value) { }

	public Query WhereNotEqualTo(FieldPath fieldPath, object value) { }

	public Query WhereNotEqualTo(string fieldPath, object value) { }

	public Query WhereNotIn(string fieldPath, IEnumerable<Object> values) { }

	public Query WhereNotIn(FieldPath fieldPath, IEnumerable<Object> values) { }

}


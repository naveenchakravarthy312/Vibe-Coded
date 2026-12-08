namespace Firebase.Firestore;

internal sealed class FirestoreCpp
{
	public static readonly int USE_FIRESTORE_FUTURE_VOID; //Field offset: 0x0

	public static string kDefaultDatabase
	{
		 get { } //Length: 184
		 set { } //Length: 180
	}

	private static FirestoreCpp() { }

	public FirestoreCpp() { }

	public static ListenerRegistrationProxy AddDocumentSnapshotListener(DocumentReferenceProxy reference, MetadataChangesProxy metadataChanges, int callbackId, ListenerDelegate callback) { }

	public static ListenerRegistrationProxy AddQuerySnapshotListener(QueryProxy query, MetadataChangesProxy metadataChanges, int callbackId, ListenerDelegate callback) { }

	public static ListenerRegistrationProxy AddSnapshotsInSyncListener(FirestoreProxy firestore, int callbackId, SnapshotsInSyncDelegate callback) { }

	public static bool AggregateQueryEquals(AggregateQueryProxy lhs, AggregateQueryProxy rhs) { }

	public static int AggregateQueryHashCode(AggregateQueryProxy query) { }

	public static bool AggregateQuerySnapshotEquals(AggregateQuerySnapshotProxy lhs, AggregateQuerySnapshotProxy rhs) { }

	public static int AggregateQuerySnapshotHashCode(AggregateQuerySnapshotProxy snapshot) { }

	public static FieldToValueMap ConvertFieldValueToMap(FieldValueProxy fieldValue) { }

	public static FieldValueVector ConvertFieldValueToVector(FieldValueProxy value) { }

	public static FieldValueProxy ConvertMapToFieldValue(FieldToValueMap wrapper) { }

	public static FieldValueProxy ConvertSnapshotToFieldValue(DocumentSnapshotProxy snapshot, ServerTimestampBehavior stb) { }

	public static FieldValueProxy ConvertVectorToFieldValue(FieldValueVector wrapper) { }

	public static bool DocumentChangeEquals(DocumentChangeProxy lhs, DocumentChangeProxy rhs) { }

	public static int DocumentChangeHashCode(DocumentChangeProxy change) { }

	public static Task DocumentReferenceSetAsync(DocumentReferenceProxy doc, FieldValueProxy fieldValue, SetOptionsProxy options) { }

	public static Task DocumentReferenceUpdateAsync(DocumentReferenceProxy doc, FieldValueProxy fieldValue) { }

	public static Task DocumentReferenceUpdateAsync(DocumentReferenceProxy doc, FieldPathToValueMap wrapper) { }

	public static bool DocumentSnapshotEquals(DocumentSnapshotProxy lhs, DocumentSnapshotProxy rhs) { }

	public static int DocumentSnapshotHashCode(DocumentSnapshotProxy snapshot) { }

	public static void ExportFix() { }

	public static FieldValueProxy FieldValueArrayRemove(FieldValueVector wrapper) { }

	public static FieldValueProxy FieldValueArrayUnion(FieldValueVector wrapper) { }

	public static FilterProxy FilterAnd(FilterVector filters) { }

	public static FilterProxy FilterArrayContainsAny(string field, FieldValueProxy values) { }

	public static FilterProxy FilterArrayContainsAny(FieldPathProxy field, FieldValueProxy values) { }

	public static FilterProxy FilterIn(string field, FieldValueProxy values) { }

	public static FilterProxy FilterIn(FieldPathProxy field, FieldValueProxy values) { }

	public static FilterProxy FilterNotIn(FieldPathProxy field, FieldValueProxy values) { }

	public static FilterProxy FilterNotIn(string field, FieldValueProxy values) { }

	public static FilterProxy FilterOr(FilterVector filters) { }

	public static string get_kDefaultDatabase() { }

	public static Task<LoadBundleTaskProgressProxy> LoadBundleAsync(FirestoreProxy firestore, string bundleData) { }

	public static Task<LoadBundleTaskProgressProxy> LoadBundleAsync(FirestoreProxy firestore, string bundleData, int callbackId, LoadBundleTaskProgressDelegate callback) { }

	public static QueryProxy QueryEndAt(QueryProxy query, FieldValueProxy values) { }

	public static QueryProxy QueryEndBefore(QueryProxy query, FieldValueProxy values) { }

	public static bool QueryEquals(QueryProxy lhs, QueryProxy rhs) { }

	public static int QueryHashCode(QueryProxy query) { }

	public static DocumentChangeVector QuerySnapshotDocumentChanges(QuerySnapshotProxy snapshot, MetadataChangesProxy metadataChanges) { }

	public static DocumentSnapshotVector QuerySnapshotDocuments(QuerySnapshotProxy snapshot) { }

	public static bool QuerySnapshotEquals(QuerySnapshotProxy lhs, QuerySnapshotProxy rhs) { }

	public static int QuerySnapshotHashCode(QuerySnapshotProxy snapshot) { }

	public static QueryProxy QueryStartAfter(QueryProxy query, FieldValueProxy values) { }

	public static QueryProxy QueryStartAt(QueryProxy query, FieldValueProxy values) { }

	public static QueryProxy QueryWhereArrayContainsAny(QueryProxy query, string field, FieldValueProxy values) { }

	public static QueryProxy QueryWhereArrayContainsAny(QueryProxy query, FieldPathProxy field, FieldValueProxy values) { }

	public static QueryProxy QueryWhereIn(QueryProxy query, string field, FieldValueProxy values) { }

	public static QueryProxy QueryWhereIn(QueryProxy query, FieldPathProxy field, FieldValueProxy values) { }

	public static QueryProxy QueryWhereNotIn(QueryProxy query, FieldPathProxy field, FieldValueProxy values) { }

	public static QueryProxy QueryWhereNotIn(QueryProxy query, string field, FieldValueProxy values) { }

	public static void set_kDefaultDatabase(string value) { }

	public static SetOptionsProxy SetOptionsMergeFieldPaths(FieldPathVector fields) { }

	public static void WriteBatchSet(WriteBatchProxy writeBatch, DocumentReferenceProxy document, FieldValueProxy data, SetOptionsProxy options) { }

	public static void WriteBatchUpdate(WriteBatchProxy batch, DocumentReferenceProxy doc, FieldToValueMap wrapper) { }

	public static void WriteBatchUpdate(WriteBatchProxy batch, DocumentReferenceProxy doc, FieldValueProxy fieldValue) { }

	public static void WriteBatchUpdate(WriteBatchProxy batch, DocumentReferenceProxy doc, FieldPathToValueMap wrapper) { }

}


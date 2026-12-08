namespace Firebase.Firestore;

internal class FirestoreProxy : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal FirestoreProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public override FirebaseApp app() { }

	public override WriteBatchProxy batch() { }

	public override Task ClearPersistenceAsync() { }

	public override CollectionReferenceProxy Collection(string collectionPath) { }

	public override QueryProxy CollectionGroup(string collectionId) { }

	public override Task DisableNetworkAsync() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	public override DocumentReferenceProxy Document(string documentPath) { }

	public override Task EnableNetworkAsync() { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(FirestoreProxy obj) { }

	internal static FirestoreProxy GetInstance(string db_name) { }

	internal static FirestoreProxy GetInstance(FirebaseApp app, string db_name) { }

	internal static FirestoreProxy GetInstance(FirebaseApp app, string db_name, out InitResult init_result_out) { }

	internal static FirestoreProxy GetInstance() { }

	internal static FirestoreProxy GetInstance(out InitResult init_result_out) { }

	internal static FirestoreProxy GetInstance(FirebaseApp app) { }

	internal static FirestoreProxy GetInstance(FirebaseApp app, out InitResult init_result_out) { }

	internal static FirestoreProxy GetInstance(string db_name, out InitResult init_result_out) { }

	public override Task<QueryProxy> NamedQueryAsync(string queryName) { }

	public static void set_log_level(LogLevel logLevel) { }

	public override void set_settings(SettingsProxy settings) { }

	public override SettingsProxy settings() { }

	internal static HandleRef swigRelease(FirestoreProxy obj) { }

	public override Task TerminateAsync() { }

	public override Task WaitForPendingWritesAsync() { }

}


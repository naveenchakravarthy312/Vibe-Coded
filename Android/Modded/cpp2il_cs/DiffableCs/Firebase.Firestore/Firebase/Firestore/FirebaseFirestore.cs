namespace Firebase.Firestore;

public sealed class FirebaseFirestore
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Func<FirestoreProxy, WriteBatch> <>9__27_0; //Field offset: 0x8
		public static Func<LoadBundleTaskProgressProxy, LoadBundleTaskProgress> <>9__41_1; //Field offset: 0x10
		public static Func<LoadBundleTaskProgressProxy, LoadBundleTaskProgress> <>9__42_3; //Field offset: 0x18
		public static Func<FirestoreProxy, Task> <>9__46_0; //Field offset: 0x20
		public static Func<FirestoreProxy, Task> <>9__47_0; //Field offset: 0x28
		public static Func<FirestoreProxy, Task> <>9__48_0; //Field offset: 0x30
		public static Func<FirestoreProxy, Task> <>9__50_0; //Field offset: 0x38

		private static <>c() { }

		public <>c() { }

		internal Task <ClearPersistenceAsync>b__50_0(FirestoreProxy proxy) { }

		internal Task <DisableNetworkAsync>b__46_0(FirestoreProxy proxy) { }

		internal Task <EnableNetworkAsync>b__47_0(FirestoreProxy proxy) { }

		internal LoadBundleTaskProgress <LoadBundleAsync>b__41_1(LoadBundleTaskProgressProxy progressProxy) { }

		internal LoadBundleTaskProgress <LoadBundleAsync>b__42_3(LoadBundleTaskProgressProxy progressProxy) { }

		internal WriteBatch <StartBatch>b__27_0(FirestoreProxy proxy) { }

		internal Task <WaitForPendingWritesAsync>b__48_0(FirestoreProxy proxy) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass24_0
	{
		public string path; //Field offset: 0x10
		public FirebaseFirestore <>4__this; //Field offset: 0x18

		public <>c__DisplayClass24_0() { }

		internal CollectionReference <Collection>b__0(FirestoreProxy proxy) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass25_0
	{
		public string path; //Field offset: 0x10
		public FirebaseFirestore <>4__this; //Field offset: 0x18

		public <>c__DisplayClass25_0() { }

		internal DocumentReference <Document>b__0(FirestoreProxy proxy) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass26_0
	{
		public string collectionId; //Field offset: 0x10
		public FirebaseFirestore <>4__this; //Field offset: 0x18

		public <>c__DisplayClass26_0() { }

		internal Query <CollectionGroup>b__0(FirestoreProxy proxy) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass30_0
	{
		public FirebaseFirestore <>4__this; //Field offset: 0x0
		public TransactionOptions options; //Field offset: 0x0
		public Func<Transaction, Task`1<T>> callback; //Field offset: 0x0

		public <>c__DisplayClass30_0`1() { }

		internal Task<T> <RunTransactionAsync>b__0(FirestoreProxy proxy) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass31_0
	{
		public Func<Transaction, Task> callback; //Field offset: 0x10

		public <>c__DisplayClass31_0() { }

		internal Task<Object> <RunTransactionAsync>b__0(Transaction transaction) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass35_0
	{
		public Action callback; //Field offset: 0x10

		public <>c__DisplayClass35_0() { }

		internal object <SnapshotsInSyncHandler>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass36_0
	{
		public int uid; //Field offset: 0x10
		public FirebaseFirestore <>4__this; //Field offset: 0x18
		public Action callback; //Field offset: 0x20

		public <>c__DisplayClass36_0() { }

		internal ListenerRegistrationProxy <ListenForSnapshotsInSync>b__0(FirestoreProxy proxy) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass41_0
	{
		public string bundleData; //Field offset: 0x10

		public <>c__DisplayClass41_0() { }

		internal Task<LoadBundleTaskProgress> <LoadBundleAsync>b__0(FirestoreProxy proxy) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass42_0
	{
		public EventHandler<LoadBundleTaskProgress> progressHandler; //Field offset: 0x10
		public FirebaseFirestore <>4__this; //Field offset: 0x18
		public Action<LoadBundleTaskProgress> action; //Field offset: 0x20
		public string bundleData; //Field offset: 0x28

		public <>c__DisplayClass42_0() { }

		internal void <LoadBundleAsync>b__0(LoadBundleTaskProgress progress) { }

		internal Task<LoadBundleTaskProgress> <LoadBundleAsync>b__1(FirestoreProxy proxy) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass42_1
	{
		public LoadBundleTaskProgress progress; //Field offset: 0x10
		public <>c__DisplayClass42_0 CS$<>8__locals1; //Field offset: 0x18

		public <>c__DisplayClass42_1() { }

		internal object <LoadBundleAsync>b__2() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass45_0
	{
		public string queryName; //Field offset: 0x10
		public FirebaseFirestore <>4__this; //Field offset: 0x18
		public Func<Task`1<QueryProxy>, Query> <>9__1; //Field offset: 0x20

		public <>c__DisplayClass45_0() { }

		internal Task<Query> <GetNamedQueryAsync>b__0(FirestoreProxy proxy) { }

		internal Query <GetNamedQueryAsync>b__1(Task<QueryProxy> queryProxy) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass54_0
	{
		public Action<FirestoreProxy> action; //Field offset: 0x10

		public <>c__DisplayClass54_0() { }

		internal object <WithFirestoreProxy>b__0(FirestoreProxy proxy) { }

	}

	private struct FirestoreInstanceCacheKey : IEquatable<FirestoreInstanceCacheKey>
	{
		[CompilerGenerated]
		[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
		private readonly FirebaseApp <App>k__BackingField; //Field offset: 0x0
		[CompilerGenerated]
		[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
		private readonly string <DatabaseName>k__BackingField; //Field offset: 0x8

		public FirebaseApp App
		{
			[CompilerGenerated]
			 get { } //Length: 8
		}

		public string DatabaseName
		{
			[CompilerGenerated]
			 get { } //Length: 8
		}

		public FirestoreInstanceCacheKey(FirebaseApp app, string databaseName) { }

		public virtual bool Equals(object obj) { }

		public override bool Equals(FirestoreInstanceCacheKey other) { }

		[CompilerGenerated]
		public FirebaseApp get_App() { }

		[CompilerGenerated]
		public string get_DatabaseName() { }

		public virtual int GetHashCode() { }

		public static bool op_Equality(FirestoreInstanceCacheKey lhs, FirestoreInstanceCacheKey rhs) { }

		public static bool op_Inequality(FirestoreInstanceCacheKey lhs, FirestoreInstanceCacheKey rhs) { }

		public virtual string ToString() { }

	}

	public sealed class LoadBundleTaskProgressDelegate : MulticastDelegate
	{

		public LoadBundleTaskProgressDelegate(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(int callbackId, IntPtr progress, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(int callbackId, IntPtr progress) { }

	}

	public sealed class SnapshotsInSyncDelegate : MulticastDelegate
	{

		public SnapshotsInSyncDelegate(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(int callbackId, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(int callbackId) { }

	}

	private static readonly IDictionary<FirestoreInstanceCacheKey, FirebaseFirestore> _instanceCache; //Field offset: 0x0
	private const string DefaultDatabase = "(default)"; //Field offset: 0x0
	private static ListenerRegistrationMap<Action> snapshotsInSyncCallbacks; //Field offset: 0x8
	private static SnapshotsInSyncDelegate snapshotsInSyncHandler; //Field offset: 0x10
	private static ListenerRegistrationMap<Action`1<LoadBundleTaskProgress>> loadBundleProgressCallbackMap; //Field offset: 0x18
	private static LoadBundleTaskProgressDelegate handler; //Field offset: 0x20
	private readonly object _isInCppInstanceCacheLock; //Field offset: 0x10
	private bool _isInCppInstanceCache; //Field offset: 0x18
	private readonly ReaderWriterLock _disposeLock; //Field offset: 0x20
	private FirestoreProxy _proxy; //Field offset: 0x28
	private readonly FirebaseFirestoreSettings _settings; //Field offset: 0x30
	private readonly TransactionManager _transactionManager; //Field offset: 0x38
	private string _databaseName; //Field offset: 0x40
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private FirebaseApp <App>k__BackingField; //Field offset: 0x48

	public private FirebaseApp App
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public static FirebaseFirestore DefaultInstance
	{
		 get { } //Length: 188
	}

	public static LogLevel LogLevel
	{
		 set { } //Length: 8
	}

	public FirebaseFirestoreSettings Settings
	{
		 get { } //Length: 8
	}

	private static FirebaseFirestore() { }

	private FirebaseFirestore(FirestoreProxy proxy, FirebaseApp app, string database) { }

	[CompilerGenerated]
	private Task <TerminateAsync>b__49_0(FirestoreProxy proxy) { }

	public Task ClearPersistenceAsync() { }

	public CollectionReference Collection(string path) { }

	public Query CollectionGroup(string collectionId) { }

	public Task DisableNetworkAsync() { }

	private void Dispose() { }

	public DocumentReference Document(string path) { }

	public Task EnableNetworkAsync() { }

	protected virtual void Finalize() { }

	[CompilerGenerated]
	public FirebaseApp get_App() { }

	public static FirebaseFirestore get_DefaultInstance() { }

	public FirebaseFirestoreSettings get_Settings() { }

	public static FirebaseFirestore GetInstance(FirebaseApp app) { }

	public static FirebaseFirestore GetInstance(string database) { }

	public static FirebaseFirestore GetInstance(FirebaseApp app, string database) { }

	public Task<Query> GetNamedQueryAsync(string queryName) { }

	public ListenerRegistration ListenForSnapshotsInSync(Action callback) { }

	public Task<LoadBundleTaskProgress> LoadBundleAsync(string bundleData) { }

	public Task<LoadBundleTaskProgress> LoadBundleAsync(string bundleData, EventHandler<LoadBundleTaskProgress> progressHandler) { }

	public Task<LoadBundleTaskProgress> LoadBundleAsync(Byte[] bundleData) { }

	public Task<LoadBundleTaskProgress> LoadBundleAsync(Byte[] bundleData, EventHandler<LoadBundleTaskProgress> progressHandler) { }

	[MonoPInvokeCallback(typeof(LoadBundleTaskProgressDelegate))]
	private static void LoadBundleTaskProgressHandler(int callbackId, IntPtr progressPtr) { }

	private void OnAppDisposed(object sender, EventArgs eventArgs) { }

	private void RemoveSelfFromInstanceCache() { }

	public Task RunTransactionAsync(TransactionOptions options, Func<Transaction, Task> callback) { }

	public Task<T> RunTransactionAsync(Func<Transaction, Task`1<T>> callback) { }

	public Task RunTransactionAsync(Func<Transaction, Task> callback) { }

	public Task<T> RunTransactionAsync(TransactionOptions options, Func<Transaction, Task`1<T>> callback) { }

	[CompilerGenerated]
	private void set_App(FirebaseApp value) { }

	public static void set_LogLevel(LogLevel value) { }

	[MonoPInvokeCallback(typeof(SnapshotsInSyncDelegate))]
	private static void SnapshotsInSyncHandler(int callbackId) { }

	public WriteBatch StartBatch() { }

	public Task TerminateAsync() { }

	public Task WaitForPendingWritesAsync() { }

	private T WithFirestoreProxy(Func<FirestoreProxy, T> func) { }

	private void WithFirestoreProxy(Action<FirestoreProxy> action) { }

}


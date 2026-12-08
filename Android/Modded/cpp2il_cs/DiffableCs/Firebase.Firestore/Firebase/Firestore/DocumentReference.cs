namespace Firebase.Firestore;

public sealed class DocumentReference : IEquatable<DocumentReference>
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass26_0
	{
		public TaskCompletionSource<Object> tcs; //Field offset: 0x10
		public Action<DocumentSnapshot> callback; //Field offset: 0x18
		public DocumentReference <>4__this; //Field offset: 0x20

		public <>c__DisplayClass26_0() { }

		internal void <Listen>b__0(DocumentSnapshotProxy snapshotProxy, FirestoreError errorCode, string errorMessage) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass26_1
	{
		public DocumentSnapshotProxy snapshotProxy; //Field offset: 0x10
		public <>c__DisplayClass26_0 CS$<>8__locals1; //Field offset: 0x18

		public <>c__DisplayClass26_1() { }

		internal object <Listen>b__1() { }

	}

	public sealed class ListenerDelegate : MulticastDelegate
	{

		public ListenerDelegate(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(int callbackId, IntPtr snapshotPtr, FirestoreError errorCode, string errorMessage, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(int callbackId, IntPtr snapshotPtr, FirestoreError errorCode, string errorMessage) { }

	}

	private static ListenerRegistrationMap<Action`3<DocumentSnapshotProxy, FirestoreError, String>> snapshotListenerCallbacks; //Field offset: 0x0
	private static ListenerDelegate documentSnapshotsHandler; //Field offset: 0x8
	private readonly DocumentReferenceProxy _proxy; //Field offset: 0x10
	private readonly FirebaseFirestore _firestore; //Field offset: 0x18

	public FirebaseFirestore Firestore
	{
		 get { } //Length: 8
	}

	public string Id
	{
		 get { } //Length: 28
	}

	public CollectionReference Parent
	{
		 get { } //Length: 128
	}

	public string Path
	{
		 get { } //Length: 28
	}

	internal DocumentReferenceProxy Proxy
	{
		internal get { } //Length: 8
	}

	private static DocumentReference() { }

	internal DocumentReference(DocumentReferenceProxy proxy, FirebaseFirestore firestore) { }

	[CompilerGenerated]
	private DocumentSnapshot <GetSnapshotAsync>b__24_0(DocumentSnapshotProxy taskResult) { }

	internal static void ClearCallbacksForOwner(FirebaseFirestore owner) { }

	public CollectionReference Collection(string path) { }

	public Task DeleteAsync() { }

	[MonoPInvokeCallback(typeof(ListenerDelegate))]
	private static void DocumentSnapshotsHandler(int callbackId, IntPtr snapshotPtr, FirestoreError errorCode, string errorMessage) { }

	public virtual bool Equals(object obj) { }

	public override bool Equals(DocumentReference other) { }

	public FirebaseFirestore get_Firestore() { }

	public string get_Id() { }

	public CollectionReference get_Parent() { }

	public string get_Path() { }

	internal DocumentReferenceProxy get_Proxy() { }

	public virtual int GetHashCode() { }

	public Task<DocumentSnapshot> GetSnapshotAsync(Source source = 0) { }

	public ListenerRegistration Listen(Action<DocumentSnapshot> callback) { }

	public ListenerRegistration Listen(MetadataChanges metadataChanges, Action<DocumentSnapshot> callback) { }

	public Task SetAsync(object documentData, SetOptions options = null) { }

	public virtual string ToString() { }

	public Task UpdateAsync(string field, object value) { }

	public Task UpdateAsync(IDictionary<FieldPath, Object> updates) { }

	public Task UpdateAsync(IDictionary<String, Object> updates) { }

}


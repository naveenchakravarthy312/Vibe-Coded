namespace Firebase.Firestore;

internal class DocumentReferenceProxy : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal DocumentReferenceProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public override CollectionReferenceProxy Collection(string collectionPath) { }

	public override Task DeleteAsync() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public override Task<DocumentSnapshotProxy> GetAsync(SourceProxy source) { }

	public override Task<DocumentSnapshotProxy> GetAsync() { }

	internal static HandleRef getCPtr(DocumentReferenceProxy obj) { }

	public override string id() { }

	public bool is_valid() { }

	public override CollectionReferenceProxy Parent() { }

	public override string path() { }

	internal static HandleRef swigRelease(DocumentReferenceProxy obj) { }

}


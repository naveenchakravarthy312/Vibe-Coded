namespace Firebase.Firestore;

internal class DocumentSnapshotProxy : IDisposable
{
	internal enum ServerTimestampBehavior
	{
		None = 0,
		Estimate = 1,
		Previous = 2,
		Default = 0,
	}

	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal DocumentSnapshotProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	public override bool exists() { }

	protected virtual void Finalize() { }

	public override FieldValueProxy Get(string field, ServerTimestampBehavior stb) { }

	public override FieldValueProxy Get(string field) { }

	public override FieldValueProxy Get(FieldPathProxy field, ServerTimestampBehavior stb) { }

	public override FieldValueProxy Get(FieldPathProxy field) { }

	internal static HandleRef getCPtr(DocumentSnapshotProxy obj) { }

	public override string id() { }

	public override SnapshotMetadataProxy metadata() { }

	public override DocumentReferenceProxy reference() { }

	internal static HandleRef swigRelease(DocumentSnapshotProxy obj) { }

}


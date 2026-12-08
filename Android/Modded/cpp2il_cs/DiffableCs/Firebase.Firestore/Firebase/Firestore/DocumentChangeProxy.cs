namespace Firebase.Firestore;

internal class DocumentChangeProxy : IDisposable
{
	internal enum Type
	{
		Added = 0,
		Modified = 1,
		Removed = 2,
	}

	public static readonly uint npos; //Field offset: 0x0
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	private static DocumentChangeProxy() { }

	internal DocumentChangeProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	public override DocumentSnapshotProxy document() { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(DocumentChangeProxy obj) { }

	public override uint new_index() { }

	public override uint old_index() { }

	internal static HandleRef swigRelease(DocumentChangeProxy obj) { }

	public override Type type() { }

}


namespace Firebase.Firestore;

internal class CollectionReferenceProxy : QueryProxy
{
	private HandleRef swigCPtr; //Field offset: 0x28

	internal CollectionReferenceProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public virtual void Dispose(bool disposing) { }

	public override DocumentReferenceProxy Document() { }

	public override DocumentReferenceProxy Document(string documentPath) { }

	internal static HandleRef getCPtr(CollectionReferenceProxy obj) { }

	public override string id() { }

	public override DocumentReferenceProxy Parent() { }

	public override string path() { }

	internal static HandleRef swigRelease(CollectionReferenceProxy obj) { }

}


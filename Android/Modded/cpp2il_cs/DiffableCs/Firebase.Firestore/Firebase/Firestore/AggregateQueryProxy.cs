namespace Firebase.Firestore;

internal class AggregateQueryProxy : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal AggregateQueryProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public override Task<AggregateQuerySnapshotProxy> GetAsync(AggregateSourceProxy aggregateSource) { }

	internal static HandleRef getCPtr(AggregateQueryProxy obj) { }

	public override QueryProxy query() { }

	internal static HandleRef swigRelease(AggregateQueryProxy obj) { }

}


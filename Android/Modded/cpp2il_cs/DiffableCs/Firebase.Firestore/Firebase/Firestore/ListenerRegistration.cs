namespace Firebase.Firestore;

public sealed class ListenerRegistration : IDisposable
{
	private readonly ListenerRegistrationProxy _proxy; //Field offset: 0x10
	internal readonly int callbackId; //Field offset: 0x18
	internal readonly TaskCompletionSource<Object> taskSource; //Field offset: 0x20
	private IListenerRegistrationMap owner; //Field offset: 0x28

	public Task ListenerTask
	{
		 get { } //Length: 72
	}

	internal ListenerRegistration(IListenerRegistrationMap owner, int callbackId, TaskCompletionSource<Object> tcs, ListenerRegistrationProxy proxy) { }

	public override void Dispose() { }

	public Task get_ListenerTask() { }

	public void Stop() { }

}


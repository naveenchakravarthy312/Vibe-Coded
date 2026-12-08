namespace Firebase.Firestore;

internal class ListenerRegistrationMap : IListenerRegistrationMap
{
	private int uidGenerator; //Field offset: 0x0
	private Dictionary<Int32, Tuple`2<Object, T>> callbacks; //Field offset: 0x0

	public ListenerRegistrationMap`1() { }

	private void AssertGenericArgumentIsDelegate() { }

	public void ClearCallbacksForOwner(object owner) { }

	public int Register(object owner, T callback) { }

	public bool TryGetCallback(int uid, out T callback) { }

	public override void Unregister(int uid) { }

}


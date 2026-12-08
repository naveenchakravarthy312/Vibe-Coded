namespace Spine.Collections;

internal class OrderedDictionaryDebugView
{
	private readonly OrderedDictionary<TKey, TValue> dictionary; //Field offset: 0x0

	[DebuggerBrowsable(DebuggerBrowsableState::RootHidden (3))]
	public KeyValuePair<TKey, TValue>[] Items
	{
		 get { } //Length: 24
	}

	public OrderedDictionaryDebugView`2(OrderedDictionary<TKey, TValue> dictionary) { }

	public KeyValuePair<TKey, TValue>[] get_Items() { }

}


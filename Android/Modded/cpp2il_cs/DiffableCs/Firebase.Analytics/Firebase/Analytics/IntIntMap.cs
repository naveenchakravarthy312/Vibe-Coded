namespace Firebase.Analytics;

[DefaultMember("Item")]
internal class IntIntMap : IDisposable, IDictionary<Int32, Int32>, ICollection<KeyValuePair`2<Int32, Int32>>, IEnumerable<KeyValuePair`2<Int32, Int32>>, IEnumerable
{
	internal sealed class IntIntMapEnumerator : IEnumerator, IEnumerator<KeyValuePair`2<Int32, Int32>>, IDisposable
	{
		private IntIntMap collectionRef; //Field offset: 0x10
		private IList<Int32> keyCollection; //Field offset: 0x18
		private int currentIndex; //Field offset: 0x20
		private object currentObject; //Field offset: 0x28
		private int currentSize; //Field offset: 0x30

		public override KeyValuePair<Int32, Int32> Current
		{
			 get { } //Length: 272
		}

		private override object global::System.Collections.IEnumerator.Current
		{
			private get { } //Length: 100
		}

		public IntIntMapEnumerator(IntIntMap collection) { }

		public override void Dispose() { }

		public override KeyValuePair<Int32, Int32> get_Current() { }

		private override object global::System.Collections.IEnumerator.get_Current() { }

		public override bool MoveNext() { }

		public override void Reset() { }

	}

	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public override int Count
	{
		 get { } //Length: 4
	}

	public override bool IsReadOnly
	{
		 get { } //Length: 8
	}

	public override int Item
	{
		 get { } //Length: 4
		 set { } //Length: 4
	}

	public override ICollection<Int32> Keys
	{
		 get { } //Length: 324
	}

	public override ICollection<Int32> Values
	{
		 get { } //Length: 548
	}

	internal IntIntMap(IntPtr cPtr, bool cMemoryOwn) { }

	public IntIntMap(IntIntMap other) { }

	public IntIntMap() { }

	public override void Add(int key, int value) { }

	public override void Add(KeyValuePair<Int32, Int32> item) { }

	public override void Clear() { }

	public override bool Contains(KeyValuePair<Int32, Int32> item) { }

	public override bool ContainsKey(int key) { }

	public override void CopyTo(KeyValuePair<Int32, Int32>[] array, int arrayIndex) { }

	public void CopyTo(KeyValuePair<Int32, Int32>[] array) { }

	private IntPtr create_iterator_begin() { }

	private void destroy_iterator(IntPtr swigiterator) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	public bool empty() { }

	protected virtual void Finalize() { }

	public override int get_Count() { }

	public override bool get_IsReadOnly() { }

	public override int get_Item(int key) { }

	public override ICollection<Int32> get_Keys() { }

	private int get_next_key(IntPtr swigiterator) { }

	public override ICollection<Int32> get_Values() { }

	internal static HandleRef getCPtr(IntIntMap obj) { }

	public IntIntMapEnumerator GetEnumerator() { }

	private int getitem(int key) { }

	private override IEnumerator<KeyValuePair`2<Int32, Int32>> global::System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<System.Int32,System.Int32>>.GetEnumerator() { }

	private override IEnumerator global::System.Collections.IEnumerable.GetEnumerator() { }

	public override bool Remove(int key) { }

	public override bool Remove(KeyValuePair<Int32, Int32> item) { }

	public override void set_Item(int key, int value) { }

	private void setitem(int key, int x) { }

	private uint size() { }

	internal static HandleRef swigRelease(IntIntMap obj) { }

	public override bool TryGetValue(int key, out int value) { }

}


namespace Firebase;

[DefaultMember("Item")]
internal class VariantVariantMap : IDisposable, IDictionary<Variant, Variant>, ICollection<KeyValuePair`2<Variant, Variant>>, IEnumerable<KeyValuePair`2<Variant, Variant>>, IEnumerable
{
	internal sealed class VariantVariantMapEnumerator : IEnumerator, IEnumerator<KeyValuePair`2<Variant, Variant>>, IDisposable
	{
		private VariantVariantMap collectionRef; //Field offset: 0x10
		private IList<Variant> keyCollection; //Field offset: 0x18
		private int currentIndex; //Field offset: 0x20
		private object currentObject; //Field offset: 0x28
		private int currentSize; //Field offset: 0x30

		public override KeyValuePair<Variant, Variant> Current
		{
			 get { } //Length: 272
		}

		private override object global::System.Collections.IEnumerator.Current
		{
			private get { } //Length: 100
		}

		public VariantVariantMapEnumerator(VariantVariantMap collection) { }

		public override void Dispose() { }

		public override KeyValuePair<Variant, Variant> get_Current() { }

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

	public override Variant Item
	{
		 get { } //Length: 4
		 set { } //Length: 4
	}

	public override ICollection<Variant> Keys
	{
		 get { } //Length: 324
	}

	public override ICollection<Variant> Values
	{
		 get { } //Length: 548
	}

	internal VariantVariantMap(IntPtr cPtr, bool cMemoryOwn) { }

	public VariantVariantMap(VariantVariantMap other) { }

	public VariantVariantMap() { }

	public override void Add(Variant key, Variant value) { }

	public override void Add(KeyValuePair<Variant, Variant> item) { }

	public override void Clear() { }

	public override bool Contains(KeyValuePair<Variant, Variant> item) { }

	public override bool ContainsKey(Variant key) { }

	public override void CopyTo(KeyValuePair<Variant, Variant>[] array, int arrayIndex) { }

	public void CopyTo(KeyValuePair<Variant, Variant>[] array) { }

	private IntPtr create_iterator_begin() { }

	private void destroy_iterator(IntPtr swigiterator) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	public bool empty() { }

	protected virtual void Finalize() { }

	public override int get_Count() { }

	public override bool get_IsReadOnly() { }

	public override Variant get_Item(Variant key) { }

	public override ICollection<Variant> get_Keys() { }

	private Variant get_next_key(IntPtr swigiterator) { }

	public override ICollection<Variant> get_Values() { }

	internal static HandleRef getCPtr(VariantVariantMap obj) { }

	public VariantVariantMapEnumerator GetEnumerator() { }

	private Variant getitem(Variant key) { }

	private override IEnumerator<KeyValuePair`2<Variant, Variant>> global::System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<Firebase.Variant,Firebase.Variant>>.GetEnumerator() { }

	private override IEnumerator global::System.Collections.IEnumerable.GetEnumerator() { }

	public override bool Remove(Variant key) { }

	public override bool Remove(KeyValuePair<Variant, Variant> item) { }

	public override void set_Item(Variant key, Variant value) { }

	private void setitem(Variant key, Variant x) { }

	private uint size() { }

	internal static HandleRef swigRelease(VariantVariantMap obj) { }

	public override bool TryGetValue(Variant key, out Variant value) { }

}


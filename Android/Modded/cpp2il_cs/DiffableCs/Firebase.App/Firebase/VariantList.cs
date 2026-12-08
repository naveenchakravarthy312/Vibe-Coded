namespace Firebase;

[DefaultMember("Item")]
internal class VariantList : IDisposable, IEnumerable, IEnumerable<Variant>
{
	internal sealed class VariantListEnumerator : IEnumerator, IEnumerator<Variant>, IDisposable
	{
		private VariantList collectionRef; //Field offset: 0x10
		private int currentIndex; //Field offset: 0x18
		private object currentObject; //Field offset: 0x20
		private int currentSize; //Field offset: 0x28

		public override Variant Current
		{
			 get { } //Length: 284
		}

		private override object global::System.Collections.IEnumerator.Current
		{
			private get { } //Length: 4
		}

		public VariantListEnumerator(VariantList collection) { }

		public override void Dispose() { }

		public override Variant get_Current() { }

		private override object global::System.Collections.IEnumerator.get_Current() { }

		public override bool MoveNext() { }

		public override void Reset() { }

	}

	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public int Capacity
	{
		 get { } //Length: 4
		 set { } //Length: 124
	}

	public int Count
	{
		 get { } //Length: 4
	}

	public bool IsFixedSize
	{
		 get { } //Length: 8
	}

	public bool IsReadOnly
	{
		 get { } //Length: 8
	}

	public bool IsSynchronized
	{
		 get { } //Length: 8
	}

	public Variant Item
	{
		 get { } //Length: 4
		 set { } //Length: 4
	}

	internal VariantList(IntPtr cPtr, bool cMemoryOwn) { }

	public VariantList(VariantList other) { }

	public VariantList(int capacity) { }

	public VariantList(IEnumerable<Variant> c) { }

	public VariantList(IEnumerable c) { }

	public VariantList() { }

	public void Add(Variant x) { }

	public void AddRange(VariantList values) { }

	private uint capacity() { }

	public void Clear() { }

	public void CopyTo(Variant[] array) { }

	public void CopyTo(int index, Variant[] array, int arrayIndex, int count) { }

	public void CopyTo(Variant[] array, int arrayIndex) { }

	public override void Dispose(bool disposing) { }

	public override void Dispose() { }

	protected virtual void Finalize() { }

	public int get_Capacity() { }

	public int get_Count() { }

	public bool get_IsFixedSize() { }

	public bool get_IsReadOnly() { }

	public bool get_IsSynchronized() { }

	public Variant get_Item(int index) { }

	internal static HandleRef getCPtr(VariantList obj) { }

	public VariantListEnumerator GetEnumerator() { }

	private Variant getitem(int index) { }

	private Variant getitemcopy(int index) { }

	public VariantList GetRange(int index, int count) { }

	private override IEnumerator<Variant> global::System.Collections.Generic.IEnumerable<Firebase.Variant>.GetEnumerator() { }

	private override IEnumerator global::System.Collections.IEnumerable.GetEnumerator() { }

	public void Insert(int index, Variant x) { }

	public void InsertRange(int index, VariantList values) { }

	public void RemoveAt(int index) { }

	public void RemoveRange(int index, int count) { }

	public static VariantList Repeat(Variant value, int count) { }

	private void reserve(uint n) { }

	public void Reverse(int index, int count) { }

	public void Reverse() { }

	public void set_Capacity(int value) { }

	public void set_Item(int index, Variant value) { }

	private void setitem(int index, Variant val) { }

	public void SetRange(int index, VariantList values) { }

	private uint size() { }

	internal static HandleRef swigRelease(VariantList obj) { }

	public Variant[] ToArray() { }

}


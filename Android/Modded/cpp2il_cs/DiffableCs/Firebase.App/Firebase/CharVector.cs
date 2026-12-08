namespace Firebase;

[DefaultMember("Item")]
internal class CharVector : IDisposable, IEnumerable, IList<Byte>, ICollection<Byte>, IEnumerable<Byte>
{
	internal sealed class CharVectorEnumerator : IEnumerator, IEnumerator<Byte>, IDisposable
	{
		private CharVector collectionRef; //Field offset: 0x10
		private int currentIndex; //Field offset: 0x18
		private object currentObject; //Field offset: 0x20
		private int currentSize; //Field offset: 0x28

		public override byte Current
		{
			 get { } //Length: 228
		}

		private override object global::System.Collections.IEnumerator.Current
		{
			private get { } //Length: 44
		}

		public CharVectorEnumerator(CharVector collection) { }

		public override void Dispose() { }

		public override byte get_Current() { }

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

	public override int Count
	{
		 get { } //Length: 4
	}

	public bool IsFixedSize
	{
		 get { } //Length: 8
	}

	public override bool IsReadOnly
	{
		 get { } //Length: 8
	}

	public bool IsSynchronized
	{
		 get { } //Length: 8
	}

	public override byte Item
	{
		 get { } //Length: 4
		 set { } //Length: 4
	}

	internal CharVector(IntPtr cPtr, bool cMemoryOwn) { }

	public CharVector(int capacity) { }

	public CharVector(CharVector other) { }

	public CharVector() { }

	public CharVector(IEnumerable c) { }

	public CharVector(IEnumerable<Byte> c) { }

	public override void Add(byte x) { }

	public void AddRange(CharVector values) { }

	private uint capacity() { }

	public override void Clear() { }

	public override bool Contains(byte value) { }

	public void CopyTo(Byte[] array) { }

	public override void CopyTo(Byte[] array, int arrayIndex) { }

	public void CopyTo(int index, Byte[] array, int arrayIndex, int count) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public int get_Capacity() { }

	public override int get_Count() { }

	public bool get_IsFixedSize() { }

	public override bool get_IsReadOnly() { }

	public bool get_IsSynchronized() { }

	public override byte get_Item(int index) { }

	internal static HandleRef getCPtr(CharVector obj) { }

	public CharVectorEnumerator GetEnumerator() { }

	private byte getitem(int index) { }

	private byte getitemcopy(int index) { }

	public CharVector GetRange(int index, int count) { }

	private override IEnumerator<Byte> global::System.Collections.Generic.IEnumerable<System.Byte>.GetEnumerator() { }

	private override IEnumerator global::System.Collections.IEnumerable.GetEnumerator() { }

	public override int IndexOf(byte value) { }

	public override void Insert(int index, byte x) { }

	public void InsertRange(int index, CharVector values) { }

	public int LastIndexOf(byte value) { }

	public override bool Remove(byte value) { }

	public override void RemoveAt(int index) { }

	public void RemoveRange(int index, int count) { }

	public static CharVector Repeat(byte value, int count) { }

	private void reserve(uint n) { }

	public void Reverse() { }

	public void Reverse(int index, int count) { }

	public void set_Capacity(int value) { }

	public override void set_Item(int index, byte value) { }

	private void setitem(int index, byte val) { }

	public void SetRange(int index, CharVector values) { }

	private uint size() { }

	internal static HandleRef swigRelease(CharVector obj) { }

	public Byte[] ToArray() { }

}


namespace Firebase;

[DefaultMember("Item")]
internal class StringList : IDisposable, IEnumerable, IList<String>, ICollection<String>, IEnumerable<String>
{
	internal sealed class StringListEnumerator : IEnumerator, IEnumerator<String>, IDisposable
	{
		private StringList collectionRef; //Field offset: 0x10
		private int currentIndex; //Field offset: 0x18
		private object currentObject; //Field offset: 0x20
		private int currentSize; //Field offset: 0x28

		public override string Current
		{
			 get { } //Length: 212
		}

		private override object global::System.Collections.IEnumerator.Current
		{
			private get { } //Length: 4
		}

		public StringListEnumerator(StringList collection) { }

		public override void Dispose() { }

		public override string get_Current() { }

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

	public override string Item
	{
		 get { } //Length: 4
		 set { } //Length: 4
	}

	internal StringList(IntPtr cPtr, bool cMemoryOwn) { }

	public StringList(int capacity) { }

	public StringList(StringList other) { }

	public StringList() { }

	public StringList(IEnumerable c) { }

	public StringList(IEnumerable<String> c) { }

	public override void Add(string x) { }

	public void AddRange(StringList values) { }

	private uint capacity() { }

	public override void Clear() { }

	public override bool Contains(string value) { }

	public void CopyTo(String[] array) { }

	public override void CopyTo(String[] array, int arrayIndex) { }

	public void CopyTo(int index, String[] array, int arrayIndex, int count) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public int get_Capacity() { }

	public override int get_Count() { }

	public bool get_IsFixedSize() { }

	public override bool get_IsReadOnly() { }

	public bool get_IsSynchronized() { }

	public override string get_Item(int index) { }

	internal static HandleRef getCPtr(StringList obj) { }

	public StringListEnumerator GetEnumerator() { }

	private string getitem(int index) { }

	private string getitemcopy(int index) { }

	public StringList GetRange(int index, int count) { }

	private override IEnumerator<String> global::System.Collections.Generic.IEnumerable<System.String>.GetEnumerator() { }

	private override IEnumerator global::System.Collections.IEnumerable.GetEnumerator() { }

	public override int IndexOf(string value) { }

	public override void Insert(int index, string x) { }

	public void InsertRange(int index, StringList values) { }

	public int LastIndexOf(string value) { }

	public override bool Remove(string value) { }

	public override void RemoveAt(int index) { }

	public void RemoveRange(int index, int count) { }

	public static StringList Repeat(string value, int count) { }

	private void reserve(uint n) { }

	public void Reverse() { }

	public void Reverse(int index, int count) { }

	public void set_Capacity(int value) { }

	public override void set_Item(int index, string value) { }

	private void setitem(int index, string val) { }

	public void SetRange(int index, StringList values) { }

	private uint size() { }

	internal static HandleRef swigRelease(StringList obj) { }

	public String[] ToArray() { }

}


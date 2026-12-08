namespace Firebase.Auth;

[DefaultMember("Item")]
internal class UserInfoInterfaceList : IDisposable, IEnumerable, IEnumerable<UserInfoInterface>
{
	internal sealed class UserInfoInterfaceListEnumerator : IEnumerator, IEnumerator<UserInfoInterface>, IDisposable
	{
		private UserInfoInterfaceList collectionRef; //Field offset: 0x10
		private int currentIndex; //Field offset: 0x18
		private object currentObject; //Field offset: 0x20
		private int currentSize; //Field offset: 0x28

		public override UserInfoInterface Current
		{
			 get { } //Length: 284
		}

		private override object global::System.Collections.IEnumerator.Current
		{
			private get { } //Length: 4
		}

		public UserInfoInterfaceListEnumerator(UserInfoInterfaceList collection) { }

		public override void Dispose() { }

		public override UserInfoInterface get_Current() { }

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

	public UserInfoInterface Item
	{
		 get { } //Length: 4
		 set { } //Length: 4
	}

	internal UserInfoInterfaceList(IntPtr cPtr, bool cMemoryOwn) { }

	public UserInfoInterfaceList(UserInfoInterfaceList other) { }

	public UserInfoInterfaceList(int capacity) { }

	public UserInfoInterfaceList(IEnumerable<UserInfoInterface> c) { }

	public UserInfoInterfaceList(IEnumerable c) { }

	public UserInfoInterfaceList() { }

	public void Add(UserInfoInterface x) { }

	public void AddRange(UserInfoInterfaceList values) { }

	private uint capacity() { }

	public void Clear() { }

	public void CopyTo(UserInfoInterface[] array) { }

	public void CopyTo(int index, UserInfoInterface[] array, int arrayIndex, int count) { }

	public void CopyTo(UserInfoInterface[] array, int arrayIndex) { }

	public override void Dispose(bool disposing) { }

	public override void Dispose() { }

	protected virtual void Finalize() { }

	public int get_Capacity() { }

	public int get_Count() { }

	public bool get_IsFixedSize() { }

	public bool get_IsReadOnly() { }

	public bool get_IsSynchronized() { }

	public UserInfoInterface get_Item(int index) { }

	internal static HandleRef getCPtr(UserInfoInterfaceList obj) { }

	public UserInfoInterfaceListEnumerator GetEnumerator() { }

	private UserInfoInterface getitem(int index) { }

	private UserInfoInterface getitemcopy(int index) { }

	public UserInfoInterfaceList GetRange(int index, int count) { }

	private override IEnumerator<UserInfoInterface> global::System.Collections.Generic.IEnumerable<Firebase.Auth.UserInfoInterface>.GetEnumerator() { }

	private override IEnumerator global::System.Collections.IEnumerable.GetEnumerator() { }

	public void Insert(int index, UserInfoInterface x) { }

	public void InsertRange(int index, UserInfoInterfaceList values) { }

	public void RemoveAt(int index) { }

	public void RemoveRange(int index, int count) { }

	public static UserInfoInterfaceList Repeat(UserInfoInterface value, int count) { }

	private void reserve(uint n) { }

	public void Reverse(int index, int count) { }

	public void Reverse() { }

	public void set_Capacity(int value) { }

	public void set_Item(int index, UserInfoInterface value) { }

	private void setitem(int index, UserInfoInterface val) { }

	public void SetRange(int index, UserInfoInterfaceList values) { }

	private uint size() { }

	internal static HandleRef swigRelease(UserInfoInterfaceList obj) { }

	public UserInfoInterface[] ToArray() { }

}


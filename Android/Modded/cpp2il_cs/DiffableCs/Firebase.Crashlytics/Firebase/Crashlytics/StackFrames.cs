namespace Firebase.Crashlytics;

[DefaultMember("Item")]
internal class StackFrames : IDisposable, IEnumerable, IEnumerable<FirebaseCrashlyticsFrame>
{
	internal sealed class StackFramesEnumerator : IEnumerator, IEnumerator<FirebaseCrashlyticsFrame>, IDisposable
	{
		private StackFrames collectionRef; //Field offset: 0x10
		private int currentIndex; //Field offset: 0x18
		private object currentObject; //Field offset: 0x20
		private int currentSize; //Field offset: 0x28

		public override FirebaseCrashlyticsFrame Current
		{
			 get { } //Length: 284
		}

		private override object global::System.Collections.IEnumerator.Current
		{
			private get { } //Length: 4
		}

		public StackFramesEnumerator(StackFrames collection) { }

		public override void Dispose() { }

		public override FirebaseCrashlyticsFrame get_Current() { }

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

	public FirebaseCrashlyticsFrame Item
	{
		 get { } //Length: 4
		 set { } //Length: 4
	}

	internal StackFrames(IntPtr cPtr, bool cMemoryOwn) { }

	public StackFrames(StackFrames other) { }

	public StackFrames(int capacity) { }

	public StackFrames(IEnumerable<FirebaseCrashlyticsFrame> c) { }

	public StackFrames(IEnumerable c) { }

	public StackFrames() { }

	public void Add(FirebaseCrashlyticsFrame x) { }

	public void AddRange(StackFrames values) { }

	private uint capacity() { }

	public void Clear() { }

	public void CopyTo(FirebaseCrashlyticsFrame[] array) { }

	public void CopyTo(int index, FirebaseCrashlyticsFrame[] array, int arrayIndex, int count) { }

	public void CopyTo(FirebaseCrashlyticsFrame[] array, int arrayIndex) { }

	public override void Dispose(bool disposing) { }

	public override void Dispose() { }

	protected virtual void Finalize() { }

	public int get_Capacity() { }

	public int get_Count() { }

	public bool get_IsFixedSize() { }

	public bool get_IsReadOnly() { }

	public bool get_IsSynchronized() { }

	public FirebaseCrashlyticsFrame get_Item(int index) { }

	internal static HandleRef getCPtr(StackFrames obj) { }

	public StackFramesEnumerator GetEnumerator() { }

	private FirebaseCrashlyticsFrame getitem(int index) { }

	private FirebaseCrashlyticsFrame getitemcopy(int index) { }

	public StackFrames GetRange(int index, int count) { }

	private override IEnumerator<FirebaseCrashlyticsFrame> global::System.Collections.Generic.IEnumerable<Firebase.Crashlytics.FirebaseCrashlyticsFrame>.GetEnumerator() { }

	private override IEnumerator global::System.Collections.IEnumerable.GetEnumerator() { }

	public void Insert(int index, FirebaseCrashlyticsFrame x) { }

	public void InsertRange(int index, StackFrames values) { }

	public void RemoveAt(int index) { }

	public void RemoveRange(int index, int count) { }

	public static StackFrames Repeat(FirebaseCrashlyticsFrame value, int count) { }

	private void reserve(uint n) { }

	public void Reverse(int index, int count) { }

	public void Reverse() { }

	public void set_Capacity(int value) { }

	public void set_Item(int index, FirebaseCrashlyticsFrame value) { }

	private void setitem(int index, FirebaseCrashlyticsFrame val) { }

	public void SetRange(int index, StackFrames values) { }

	private uint size() { }

	internal static HandleRef swigRelease(StackFrames obj) { }

	public FirebaseCrashlyticsFrame[] ToArray() { }

}


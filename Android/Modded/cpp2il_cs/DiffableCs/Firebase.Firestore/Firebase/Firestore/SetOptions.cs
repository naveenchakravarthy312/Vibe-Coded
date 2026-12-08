namespace Firebase.Firestore;

public sealed class SetOptions
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Func<String, FieldPath> <>9__11_0; //Field offset: 0x8
		public static Func<FieldPath, String> <>9__13_0; //Field offset: 0x10
		public static Func<Int32, FieldPath, Int32> <>9__15_0; //Field offset: 0x18

		private static <>c() { }

		public <>c() { }

		internal int <GetHashCode>b__15_0(int current, FieldPath f) { }

		internal FieldPath <MergeFields>b__11_0(string fieldPath) { }

		internal string <ToString>b__13_0(FieldPath f) { }

	}

	private enum Type
	{
		Overwrite = 0,
		Merge = 1,
	}

	private readonly SetOptionsProxy _proxy; //Field offset: 0x10
	private Type setType; //Field offset: 0x18
	private FieldPath[] fields; //Field offset: 0x20

	public static SetOptions MergeAll
	{
		 get { } //Length: 164
	}

	public static SetOptions Overwrite
	{
		 get { } //Length: 192
	}

	internal SetOptionsProxy Proxy
	{
		internal get { } //Length: 8
	}

	private SetOptions(SetOptionsProxy proxy) { }

	public virtual bool Equals(object obj) { }

	private bool Equals(SetOptions other) { }

	public static SetOptions get_MergeAll() { }

	public static SetOptions get_Overwrite() { }

	internal SetOptionsProxy get_Proxy() { }

	public virtual int GetHashCode() { }

	public static SetOptions MergeFields(String[] fields) { }

	public static SetOptions MergeFields(FieldPath[] fields) { }

	public virtual string ToString() { }

}


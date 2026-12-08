namespace Firebase.Firestore;

public sealed class FieldPath : IEquatable<FieldPath>
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Func<String, Boolean> <>9__9_0; //Field offset: 0x8

		private static <>c() { }

		public <>c() { }

		internal bool <.ctor>b__9_0(string n) { }

	}

	private static readonly Char[] dotSplit; //Field offset: 0x0
	private static readonly Char[] prohibitedCharacters; //Field offset: 0x8
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private static readonly FieldPath <DocumentId>k__BackingField; //Field offset: 0x10
	private readonly String[] _segments; //Field offset: 0x10
	private string _encodedPath; //Field offset: 0x18

	public static FieldPath DocumentId
	{
		[CompilerGenerated]
		 get { } //Length: 88
	}

	internal string EncodedPath
	{
		internal get { } //Length: 128
	}

	private static FieldPath() { }

	private FieldPath(String[] segments, bool trusted) { }

	public FieldPath(String[] segments) { }

	internal FieldPathProxy ConvertToProxy() { }

	public virtual bool Equals(object obj) { }

	public override bool Equals(FieldPath other) { }

	internal static FieldPath FromDotSeparatedString(string path) { }

	[CompilerGenerated]
	public static FieldPath get_DocumentId() { }

	internal string get_EncodedPath() { }

	private static string GetCanonicalPath(String[] fields) { }

	public virtual int GetHashCode() { }

	private static bool IsValidIdentifier(string identifier) { }

	public virtual string ToString() { }

}


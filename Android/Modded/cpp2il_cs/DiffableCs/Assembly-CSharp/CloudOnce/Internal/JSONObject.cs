namespace CloudOnce.Internal;

[DefaultMember("Item")]
public class JSONObject
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass75_0
	{
		public string name; //Field offset: 0x10

		public <>c__DisplayClass75_0() { }

		internal bool <HasField>b__0(string t) { }

	}

	internal sealed class AddJsonContents : MulticastDelegate
	{

		public AddJsonContents(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(JSONObject self, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(JSONObject self) { }

	}

	internal enum Type
	{
		Null = 0,
		String = 1,
		Number = 2,
		Object = 3,
		Array = 4,
		Bool = 5,
		Baked = 6,
	}

	private const int maxDepth = 100; //Field offset: 0x0
	private const string infinity = ""INFINITY""; //Field offset: 0x0
	private const string negInfinity = ""NEGINFINITY""; //Field offset: 0x0
	private const string nan = ""NaN""; //Field offset: 0x0
	private static readonly Char[] s_whitespace; //Field offset: 0x0
	[CompilerGenerated]
	private List<JSONObject> <List>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	private Type <ObjectType>k__BackingField; //Field offset: 0x18
	[CompilerGenerated]
	private List<String> <Keys>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	private string <String>k__BackingField; //Field offset: 0x28
	[CompilerGenerated]
	private float <F>k__BackingField; //Field offset: 0x30
	[CompilerGenerated]
	private bool <B>k__BackingField; //Field offset: 0x34

	public private bool B
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private float F
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public bool IsContainer
	{
		 get { } //Length: 20
	}

	public JSONObject Item
	{
		 get { } //Length: 128
		 set { } //Length: 144
	}

	public JSONObject Item
	{
		 get { } //Length: 4
		 set { } //Length: 4
	}

	public private List<String> Keys
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private List<JSONObject> List
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public Type ObjectType
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public private string String
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	private static JSONObject() { }

	public JSONObject(string str, int maxDepth = -2, bool storeExcessLevels = false, bool strict = false) { }

	public JSONObject() { }

	public JSONObject(IEnumerable<JSONObject> objects) { }

	public JSONObject(AddJsonContents content) { }

	public JSONObject(Type t) { }

	public JSONObject(Dictionary<String, String> dic) { }

	public JSONObject(float f) { }

	public JSONObject(bool b) { }

	public JSONObject(Dictionary<String, JSONObject> dic) { }

	public void Absorb(JSONObject obj) { }

	public void Add(JSONObject obj) { }

	public void AddField(string name, float val) { }

	public void AddField(string name, bool val) { }

	public void AddField(string name, JSONObject obj) { }

	public void AddField(string name, string val) { }

	public static JSONObject Create(bool val) { }

	public static JSONObject Create(Dictionary<String, Single> dic) { }

	public static JSONObject Create(Dictionary<String, String> dic) { }

	public static JSONObject Create(AddJsonContents content) { }

	public static JSONObject Create(string val, int maxDepth = -2, bool storeExcessLevels = false, bool strict = false) { }

	public static JSONObject Create(int val) { }

	public static JSONObject Create(Type t) { }

	public static JSONObject Create(float val) { }

	public static JSONObject Create() { }

	public static JSONObject CreateBakedObject(string val) { }

	public static JSONObject CreateStringObject(string val) { }

	[CompilerGenerated]
	public bool get_B() { }

	[CompilerGenerated]
	public float get_F() { }

	public bool get_IsContainer() { }

	public JSONObject get_Item(string index) { }

	public JSONObject get_Item(int index) { }

	[CompilerGenerated]
	public List<String> get_Keys() { }

	[CompilerGenerated]
	public List<JSONObject> get_List() { }

	[CompilerGenerated]
	public Type get_ObjectType() { }

	[CompilerGenerated]
	public string get_String() { }

	private JSONObject GetField(string name) { }

	private bool HasField(string name) { }

	public bool HasFields(String[] names) { }

	public static bool op_Implicit(JSONObject o) { }

	private void Parse(string str, int maxDepth = -2, bool storeExcessLevels = false, bool strict = false) { }

	private string Print(bool pretty = false) { }

	public void RemoveField(string name) { }

	[CompilerGenerated]
	private void set_B(bool value) { }

	[CompilerGenerated]
	private void set_F(float value) { }

	public void set_Item(int index, JSONObject value) { }

	public void set_Item(string index, JSONObject value) { }

	[CompilerGenerated]
	private void set_Keys(List<String> value) { }

	[CompilerGenerated]
	private void set_List(List<JSONObject> value) { }

	[CompilerGenerated]
	public void set_ObjectType(Type value) { }

	[CompilerGenerated]
	private void set_String(string value) { }

	private void SetField(string name, JSONObject obj) { }

	private void Stringify(int depth, StringBuilder builder, bool pretty = false) { }

	public static JSONObject StringObject(string val) { }

	public Dictionary<String, String> ToDictionary() { }

	public virtual string ToString() { }

	public string ToString(bool pretty) { }

}


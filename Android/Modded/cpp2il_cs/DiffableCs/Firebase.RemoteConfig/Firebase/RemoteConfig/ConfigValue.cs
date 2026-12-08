namespace Firebase.RemoteConfig;

public struct ConfigValue
{
	internal static Regex booleanTruePattern; //Field offset: 0x0
	internal static Regex booleanFalsePattern; //Field offset: 0x8
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private Byte[] <Data>k__BackingField; //Field offset: 0x0
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private ValueSource <Source>k__BackingField; //Field offset: 0x8

	public bool BooleanValue
	{
		 get { } //Length: 272
	}

	public IEnumerable<Byte> ByteArrayValue
	{
		 get { } //Length: 84
	}

	internal Byte[] Data
	{
		[CompilerGenerated]
		internal get { } //Length: 8
		[CompilerGenerated]
		internal set { } //Length: 8
	}

	public double DoubleValue
	{
		 get { } //Length: 196
	}

	public long LongValue
	{
		 get { } //Length: 196
	}

	public internal ValueSource Source
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		internal set { } //Length: 8
	}

	public string StringValue
	{
		 get { } //Length: 124
	}

	private static ConfigValue() { }

	internal ConfigValue(Byte[] data, ValueSource source) { }

	public bool get_BooleanValue() { }

	public IEnumerable<Byte> get_ByteArrayValue() { }

	[CompilerGenerated]
	internal Byte[] get_Data() { }

	public double get_DoubleValue() { }

	public long get_LongValue() { }

	[CompilerGenerated]
	public ValueSource get_Source() { }

	public string get_StringValue() { }

	[CompilerGenerated]
	internal void set_Data(Byte[] value) { }

	[CompilerGenerated]
	internal void set_Source(ValueSource value) { }

}


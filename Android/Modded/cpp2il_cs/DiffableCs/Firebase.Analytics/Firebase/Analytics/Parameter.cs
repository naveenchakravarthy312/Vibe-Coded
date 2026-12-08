namespace Firebase.Analytics;

public class Parameter
{
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private string <Name>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private object <Value>k__BackingField; //Field offset: 0x18

	internal string Name
	{
		[CompilerGenerated]
		internal get { } //Length: 8
		[CompilerGenerated]
		internal set { } //Length: 8
	}

	internal object Value
	{
		[CompilerGenerated]
		internal get { } //Length: 8
		[CompilerGenerated]
		internal set { } //Length: 8
	}

	public Parameter(string parameterName, string parameterValue) { }

	public Parameter(string parameterName, long parameterValue) { }

	public Parameter(string parameterName, double parameterValue) { }

	public Parameter(string parameterName, IDictionary<String, Object> parameterValue) { }

	public Parameter(string parameterName, IEnumerable<IDictionary`2<String, Object>> parameterValue) { }

	[CompilerGenerated]
	internal string get_Name() { }

	[CompilerGenerated]
	internal object get_Value() { }

	[CompilerGenerated]
	internal void set_Name(string value) { }

	[CompilerGenerated]
	internal void set_Value(object value) { }

}


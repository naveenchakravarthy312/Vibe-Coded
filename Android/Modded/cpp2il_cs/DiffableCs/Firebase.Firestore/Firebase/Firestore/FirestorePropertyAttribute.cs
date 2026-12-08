namespace Firebase.Firestore;

[AttributeUsage(AttributeTargets::Property (128))]
public sealed class FirestorePropertyAttribute : Attribute
{
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private string <Name>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private Type <ConverterType>k__BackingField; //Field offset: 0x18

	public Type ConverterType
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public string Name
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public FirestorePropertyAttribute() { }

	public FirestorePropertyAttribute(string name) { }

	[CompilerGenerated]
	public Type get_ConverterType() { }

	[CompilerGenerated]
	public string get_Name() { }

	[CompilerGenerated]
	public void set_ConverterType(Type value) { }

	[CompilerGenerated]
	public void set_Name(string value) { }

}


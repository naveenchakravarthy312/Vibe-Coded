//Type is in global namespace

public class TypeAttribute : Attribute
{
	[Nullable(2)]
	public string type; //Field offset: 0x10

	public TypeAttribute(string t) { }

}


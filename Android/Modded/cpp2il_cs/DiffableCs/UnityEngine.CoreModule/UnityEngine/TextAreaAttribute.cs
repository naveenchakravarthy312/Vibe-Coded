namespace UnityEngine;

[AttributeUsage(384, Inherited = True, AllowMultiple = False)]
public sealed class TextAreaAttribute : PropertyAttribute
{
	public readonly int minLines; //Field offset: 0x14
	public readonly int maxLines; //Field offset: 0x18

	public TextAreaAttribute(int minLines, int maxLines) { }

}


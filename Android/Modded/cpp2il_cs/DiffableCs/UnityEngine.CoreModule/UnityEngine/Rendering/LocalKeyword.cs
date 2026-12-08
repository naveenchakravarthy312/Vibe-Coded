namespace UnityEngine.Rendering;

[IsReadOnly]
[NativeHeader("Runtime/Graphics/ShaderScriptBindings.h")]
[NativeHeader("Runtime/Shaders/Keywords/KeywordSpaceScriptBindings.h")]
[UsedByNativeCode]
public struct LocalKeyword : IEquatable<LocalKeyword>
{
	internal readonly LocalKeywordSpace m_SpaceInfo; //Field offset: 0x0
	internal readonly string m_Name; //Field offset: 0x8
	internal readonly uint m_Index; //Field offset: 0x10

	public string name
	{
		 get { } //Length: 8
	}

	public virtual bool Equals(object o) { }

	public override bool Equals(LocalKeyword rhs) { }

	public string get_name() { }

	public virtual int GetHashCode() { }

	public virtual string ToString() { }

}


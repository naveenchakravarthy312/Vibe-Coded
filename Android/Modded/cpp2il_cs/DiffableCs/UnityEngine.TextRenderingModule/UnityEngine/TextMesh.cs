namespace UnityEngine;

[NativeClass("TextRenderingPrivate::TextMesh")]
[NativeHeader("Modules/TextRendering/Public/TextMesh.h")]
[RequireComponent(typeof(Transform), typeof(MeshRenderer))]
public sealed class TextMesh : Component
{

	public string text
	{
		 set { } //Length: 412
	}

	public TextMesh() { }

	public void set_text(string value) { }

	private static void set_text_Injected(IntPtr _unity_self, ref ManagedSpanWrapper value) { }

}


namespace UnityEngine;

[NativeHeader("Runtime/Graphics/LineRenderer.h")]
[NativeHeader("Runtime/Graphics/GraphicsScriptBindings.h")]
public sealed class LineRenderer : Renderer
{

	[NativeProperty("PositionsCount")]
	public int positionCount
	{
		 set { } //Length: 128
	}

	public LineRenderer() { }

	public void set_positionCount(int value) { }

	private static void set_positionCount_Injected(IntPtr _unity_self, int value) { }

	public void SetPosition(int index, Vector3 position) { }

	private static void SetPosition_Injected(IntPtr _unity_self, int index, in Vector3 position) { }

}


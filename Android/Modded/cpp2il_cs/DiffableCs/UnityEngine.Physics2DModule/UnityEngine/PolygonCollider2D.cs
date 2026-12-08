namespace UnityEngine;

[NativeHeader("Modules/Physics2D/Public/PolygonCollider2D.h")]
public sealed class PolygonCollider2D : Collider2D
{

	public PolygonCollider2D() { }

	public void SetPath(int index, Vector2[] points) { }

	[NativeMethod("SetPath_Binding")]
	private void SetPath_Internal(int index, Vector2[] points) { }

	private static void SetPath_Internal_Injected(IntPtr _unity_self, int index, ref ManagedSpanWrapper points) { }

}


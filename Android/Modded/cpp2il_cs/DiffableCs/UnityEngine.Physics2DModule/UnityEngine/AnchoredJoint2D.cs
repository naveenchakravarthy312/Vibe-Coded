namespace UnityEngine;

[NativeHeader("Modules/Physics2D/AnchoredJoint2D.h")]
public class AnchoredJoint2D : Joint2D
{

	public Vector2 connectedAnchor
	{
		 get { } //Length: 136
	}

	public AnchoredJoint2D() { }

	public Vector2 get_connectedAnchor() { }

	private static void get_connectedAnchor_Injected(IntPtr _unity_self, out Vector2 ret) { }

}


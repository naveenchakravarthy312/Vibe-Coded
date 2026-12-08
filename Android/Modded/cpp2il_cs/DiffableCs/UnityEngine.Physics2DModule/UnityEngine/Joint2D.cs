namespace UnityEngine;

[NativeHeader("Modules/Physics2D/Joint2D.h")]
[RequireComponent(typeof(Transform), typeof(Rigidbody2D))]
public class Joint2D : Behaviour
{

	public Rigidbody2D connectedBody
	{
		 get { } //Length: 148
	}

	public Joint2D() { }

	public Rigidbody2D get_connectedBody() { }

	private static IntPtr get_connectedBody_Injected(IntPtr _unity_self) { }

}


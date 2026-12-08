namespace UnityEngine;

[NativeHeader("Modules/Physics/Collider.h")]
public class Collider : Component
{

	public Rigidbody attachedRigidbody
	{
		[NativeMethod("GetRigidbody")]
		 get { } //Length: 148
	}

	[NativeMethod("GetRigidbody")]
	public Rigidbody get_attachedRigidbody() { }

	private static IntPtr get_attachedRigidbody_Injected(IntPtr _unity_self) { }

}


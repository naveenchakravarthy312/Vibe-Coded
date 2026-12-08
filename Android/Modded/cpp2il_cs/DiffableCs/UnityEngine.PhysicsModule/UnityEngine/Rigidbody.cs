namespace UnityEngine;

[NativeHeader("Modules/Physics/Rigidbody.h")]
[RequireComponent(typeof(Transform))]
public class Rigidbody : Component
{

	public Vector3 position
	{
		 set { } //Length: 144
	}

	public Quaternion rotation
	{
		 set { } //Length: 144
	}

	public Rigidbody() { }

	public void AddForce(Vector3 force, ForceMode mode) { }

	[ExcludeFromDocs]
	public void AddForce(Vector3 force) { }

	private static void AddForce_Injected(IntPtr _unity_self, in Vector3 force, ForceMode mode) { }

	public void MovePosition(Vector3 position) { }

	private static void MovePosition_Injected(IntPtr _unity_self, in Vector3 position) { }

	public void set_position(Vector3 value) { }

	private static void set_position_Injected(IntPtr _unity_self, in Vector3 value) { }

	public void set_rotation(Quaternion value) { }

	private static void set_rotation_Injected(IntPtr _unity_self, in Quaternion value) { }

}


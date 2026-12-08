namespace UnityEngine;

[NativeHeader("Modules/Physics2D/Public/Rigidbody2D.h")]
[RequireComponent(typeof(Transform))]
public sealed class Rigidbody2D : Component
{

	public RigidbodyType2D bodyType
	{
		[NativeMethod("SetBodyType_Binding")]
		 set { } //Length: 128
	}

	public float gravityScale
	{
		 set { } //Length: 136
	}

	[EditorBrowsable(EditorBrowsableState::Never (1))]
	[ExcludeFromDocs]
	[Obsolete("Please use Rigidbody2D.bodyType instead.", False)]
	public bool isKinematic
	{
		 set { } //Length: 20
	}

	public Vector2 position
	{
		 set { } //Length: 132
	}

	public float rotation
	{
		 set { } //Length: 136
	}

	public Rigidbody2D() { }

	public void MovePosition(Vector2 position) { }

	private static void MovePosition_Injected(IntPtr _unity_self, in Vector2 position) { }

	[NativeMethod("SetBodyType_Binding")]
	public void set_bodyType(RigidbodyType2D value) { }

	private static void set_bodyType_Injected(IntPtr _unity_self, RigidbodyType2D value) { }

	public void set_gravityScale(float value) { }

	private static void set_gravityScale_Injected(IntPtr _unity_self, float value) { }

	public void set_isKinematic(bool value) { }

	public void set_position(Vector2 value) { }

	private static void set_position_Injected(IntPtr _unity_self, in Vector2 value) { }

	public void set_rotation(float value) { }

	private static void set_rotation_Injected(IntPtr _unity_self, float value) { }

}


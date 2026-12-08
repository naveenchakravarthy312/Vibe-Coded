namespace UnityEngine;

[NativeHeader("Modules/Physics2D/Public/Collider2D.h")]
[RequireComponent(typeof(Transform))]
[RequiredByNativeCode(Optional = True)]
public class Collider2D : Behaviour
{

	public bool isTrigger
	{
		 set { } //Length: 128
	}

	public Collider2D() { }

	public void set_isTrigger(bool value) { }

	private static void set_isTrigger_Injected(IntPtr _unity_self, bool value) { }

}


namespace UnityEngine.Jobs;

[NativeHeader("Runtime/Transform/ScriptBindings/TransformAccess.bindings.h")]
public struct TransformAccess
{
	private IntPtr hierarchy; //Field offset: 0x0
	private int index; //Field offset: 0x8

	public Matrix4x4 localToWorldMatrix
	{
		 get { } //Length: 108
	}

	public Matrix4x4 worldToLocalMatrix
	{
		 get { } //Length: 108
	}

	public Matrix4x4 get_localToWorldMatrix() { }

	public Matrix4x4 get_worldToLocalMatrix() { }

	[NativeMethod(Name = "TransformAccessBindings::GetLocalToWorldMatrix", IsThreadSafe = True, IsFreeFunction = True, ThrowsException = True)]
	private static void GetLocalToWorldMatrix(ref TransformAccess access, out Matrix4x4 m) { }

	[NativeMethod(Name = "TransformAccessBindings::GetWorldToLocalMatrix", IsThreadSafe = True, IsFreeFunction = True, ThrowsException = True)]
	private static void GetWorldToLocalMatrix(ref TransformAccess access, out Matrix4x4 m) { }

}


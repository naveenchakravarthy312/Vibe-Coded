namespace UnityEngine;

[NativeHeader("Runtime/Graphics/Mesh/MeshFilter.h")]
[RequireComponent(typeof(Transform))]
public sealed class MeshFilter : Component
{

	public Mesh sharedMesh
	{
		 set { } //Length: 180
	}

	public MeshFilter() { }

	[RequiredByNativeCode]
	private void DontStripMeshFilter() { }

	public void set_sharedMesh(Mesh value) { }

	private static void set_sharedMesh_Injected(IntPtr _unity_self, IntPtr value) { }

}


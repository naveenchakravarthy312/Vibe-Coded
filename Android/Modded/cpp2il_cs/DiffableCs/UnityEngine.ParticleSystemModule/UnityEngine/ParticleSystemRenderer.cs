namespace UnityEngine;

[NativeHeader("ParticleSystemScriptingClasses.h")]
[NativeHeader("Modules/ParticleSystem/ParticleSystemRenderer.h")]
[NativeHeader("Modules/ParticleSystem/ScriptBindings/ParticleSystemRendererScriptBindings.h")]
[RequireComponent(typeof(Transform))]
public sealed class ParticleSystemRenderer : Renderer
{

	public float sortingFudge
	{
		 set { } //Length: 136
	}

	public ParticleSystemRenderer() { }

	[FreeFunction(Name = "ParticleSystemRendererScriptBindings::GetMeshes", HasExplicitThis = True)]
	[RequiredByNativeCode]
	public int GetMeshes(out Mesh[] meshes) { }

	private static int GetMeshes_Injected(IntPtr _unity_self, out Mesh[] meshes) { }

	public void set_sortingFudge(float value) { }

	private static void set_sortingFudge_Injected(IntPtr _unity_self, float value) { }

}


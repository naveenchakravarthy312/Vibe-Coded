namespace UnityEngine;

[NativeHeader("Runtime/Shaders/ComputeShader.h")]
[NativeHeader("Runtime/Graphics/ShaderScriptBindings.h")]
[NativeHeader("Runtime/Shaders/Keywords/KeywordSpaceScriptBindings.h")]
[NativeHeader("Runtime/Shaders/GpuPrograms/ShaderVariantCollection.h")]
[NativeHeader("Runtime/Shaders/ShaderNameRegistry.h")]
[NativeHeader("Runtime/Shaders/Shader.h")]
[NativeHeader("Runtime/Graphics/ShaderScriptBindings.h")]
[NativeHeader("Runtime/Misc/ResourceManager.h")]
public sealed class Shader : object
{

	public static string globalRenderPipeline
	{
		 set { } //Length: 360
	}

	public LocalKeywordSpace keywordSpace
	{
		 get { } //Length: 136
	}

	private Shader() { }

	public static Shader Find(string name) { }

	public LocalKeywordSpace get_keywordSpace() { }

	private static void get_keywordSpace_Injected(IntPtr _unity_self, out LocalKeywordSpace ret) { }

	[FreeFunction(Name = "ShaderScripting::PropertyToID", IsThreadSafe = True)]
	public static int PropertyToID(string name) { }

	private static int PropertyToID_Injected(ref ManagedSpanWrapper name) { }

	public static void set_globalRenderPipeline(string value) { }

	private static void set_globalRenderPipeline_Injected(ref ManagedSpanWrapper value) { }

	public static void SetGlobalBuffer(string name, ComputeBuffer value) { }

	[FreeFunction("ShaderScripting::SetGlobalBuffer")]
	private static void SetGlobalBufferImpl(int name, ComputeBuffer value) { }

	private static void SetGlobalBufferImpl_Injected(int name, IntPtr value) { }

	[FreeFunction("ShaderScripting::TagToID")]
	internal static int TagToID(string name) { }

	private static int TagToID_Injected(ref ManagedSpanWrapper name) { }

}


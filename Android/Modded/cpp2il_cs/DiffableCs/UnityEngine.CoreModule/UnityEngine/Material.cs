namespace UnityEngine;

[NativeHeader("Runtime/Graphics/ShaderScriptBindings.h")]
[NativeHeader("Runtime/Shaders/Material.h")]
public class Material : object
{
	private static readonly int k_ColorId; //Field offset: 0x0
	private static readonly int k_MainTexId; //Field offset: 0x4

	public Color color
	{
		 set { } //Length: 164
	}

	[NativeProperty("EnableInstancingVariants")]
	public bool enableInstancing
	{
		 set { } //Length: 172
	}

	public Texture mainTexture
	{
		 get { } //Length: 116
		 set { } //Length: 124
	}

	public Shader shader
	{
		 get { } //Length: 184
		 set { } //Length: 216
	}

	public String[] shaderKeywords
	{
		 get { } //Length: 4
		 set { } //Length: 4
	}

	private static Material() { }

	public Material(Shader shader) { }

	[RequiredByNativeCode]
	public Material(Material source) { }

	[EditorBrowsable(EditorBrowsableState::Never (1))]
	[Obsolete("Creating materials from shader source string is no longer supported. Use Shader assets instead.", False)]
	public Material(string contents) { }

	public int ComputeCRC() { }

	private static int ComputeCRC_Injected(IntPtr _unity_self) { }

	[FreeFunction("MaterialScripting::CopyPropertiesFrom", HasExplicitThis = True)]
	public void CopyPropertiesFromMaterial(Material mat) { }

	private static void CopyPropertiesFromMaterial_Injected(IntPtr _unity_self, IntPtr mat) { }

	[FreeFunction("MaterialScripting::CreateWithMaterial")]
	private static void CreateWithMaterial(Material self, Material source) { }

	private static void CreateWithMaterial_Injected(Material self, IntPtr source) { }

	[FreeFunction("MaterialScripting::CreateWithShader")]
	private static void CreateWithShader(Material self, Shader shader) { }

	private static void CreateWithShader_Injected(Material self, IntPtr shader) { }

	[FreeFunction("MaterialScripting::CreateWithString")]
	private static void CreateWithString(Material self) { }

	public void DisableKeyword(string keyword) { }

	private static void DisableKeyword_Injected(IntPtr _unity_self, ref ManagedSpanWrapper keyword) { }

	public void EnableKeyword(string keyword) { }

	private static void EnableKeyword_Injected(IntPtr _unity_self, ref ManagedSpanWrapper keyword) { }

	public Texture get_mainTexture() { }

	public Shader get_shader() { }

	private static IntPtr get_shader_Injected(IntPtr _unity_self) { }

	public String[] get_shaderKeywords() { }

	public Color GetColor(string name) { }

	[NativeName("GetColorFromScript")]
	private Color GetColorImpl(int name) { }

	private static void GetColorImpl_Injected(IntPtr _unity_self, int name, out Color ret) { }

	[NativeName("GetFirstPropertyNameIdByAttributeFromScript")]
	private int GetFirstPropertyNameIdByAttribute(ShaderPropertyFlags attributeFlag) { }

	private static int GetFirstPropertyNameIdByAttribute_Injected(IntPtr _unity_self, ShaderPropertyFlags attributeFlag) { }

	public float GetFloat(int nameID) { }

	[NativeName("GetFloatFromScript")]
	private float GetFloatImpl(int name) { }

	private static float GetFloatImpl_Injected(IntPtr _unity_self, int name) { }

	[FreeFunction("MaterialScripting::GetShaderKeywords", HasExplicitThis = True)]
	private String[] GetShaderKeywords() { }

	private static String[] GetShaderKeywords_Injected(IntPtr _unity_self) { }

	public Texture GetTexture(int nameID) { }

	public Texture GetTexture(string name) { }

	[NativeName("GetTextureFromScript")]
	private Texture GetTextureImpl(int name) { }

	private static IntPtr GetTextureImpl_Injected(IntPtr _unity_self, int name) { }

	public bool HasFloat(int nameID) { }

	[NativeName("HasFloatFromScript")]
	private bool HasFloatImpl(int name) { }

	private static bool HasFloatImpl_Injected(IntPtr _unity_self, int name) { }

	[NativeName("HasPropertyFromScript")]
	public bool HasProperty(int nameID) { }

	public bool HasProperty(string name) { }

	private static bool HasProperty_Injected(IntPtr _unity_self, int nameID) { }

	public bool IsKeywordEnabled(string keyword) { }

	private static bool IsKeywordEnabled_Injected(IntPtr _unity_self, ref ManagedSpanWrapper keyword) { }

	public void set_color(Color value) { }

	public void set_enableInstancing(bool value) { }

	private static void set_enableInstancing_Injected(IntPtr _unity_self, bool value) { }

	public void set_mainTexture(Texture value) { }

	public void set_shader(Shader value) { }

	private static void set_shader_Injected(IntPtr _unity_self, IntPtr value) { }

	public void set_shaderKeywords(String[] value) { }

	public void SetColor(int nameID, Color value) { }

	public void SetColor(string name, Color value) { }

	[NativeName("SetColorFromScript")]
	private void SetColorImpl(int name, Color value) { }

	private static void SetColorImpl_Injected(IntPtr _unity_self, int name, in Color value) { }

	public void SetFloat(int nameID, float value) { }

	public void SetFloat(string name, float value) { }

	[NativeName("SetFloatFromScript")]
	private void SetFloatImpl(int name, float value) { }

	private static void SetFloatImpl_Injected(IntPtr _unity_self, int name, float value) { }

	public void SetInt(string name, int value) { }

	[FreeFunction("MaterialScripting::SetPass", HasExplicitThis = True)]
	public bool SetPass(int pass) { }

	private static bool SetPass_Injected(IntPtr _unity_self, int pass) { }

	[FreeFunction("MaterialScripting::SetShaderKeywords", HasExplicitThis = True)]
	private void SetShaderKeywords(String[] names) { }

	private static void SetShaderKeywords_Injected(IntPtr _unity_self, String[] names) { }

	public void SetTexture(int nameID, Texture value) { }

	[NativeName("SetTextureFromScript")]
	private void SetTextureImpl(int name, Texture value) { }

	private static void SetTextureImpl_Injected(IntPtr _unity_self, int name, IntPtr value) { }

}


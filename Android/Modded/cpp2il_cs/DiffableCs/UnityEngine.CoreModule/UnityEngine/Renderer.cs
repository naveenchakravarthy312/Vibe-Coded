namespace UnityEngine;

[NativeHeader("Runtime/Graphics/Renderer.h")]
[NativeHeader("Runtime/Graphics/GraphicsScriptBindings.h")]
[RequireComponent(typeof(Transform))]
[UsedByNativeCode]
public class Renderer : Component
{

	public Bounds bounds
	{
		[FreeFunction(Name = "RendererScripting::GetWorldBounds", HasExplicitThis = True)]
		 get { } //Length: 164
	}

	public bool enabled
	{
		 get { } //Length: 120
		 set { } //Length: 128
	}

	public bool isVisible
	{
		[NativeName("IsVisibleInScene")]
		 get { } //Length: 120
	}

	public LightProbeUsage lightProbeUsage
	{
		 get { } //Length: 120
		 set { } //Length: 128
	}

	public Bounds localBounds
	{
		[NativeName("SetLocalAABB")]
		 set { } //Length: 128
	}

	public Material material
	{
		 get { } //Length: 4
		 set { } //Length: 4
	}

	public Material[] materials
	{
		 set { } //Length: 4
	}

	public MotionVectorGenerationMode motionVectorGenerationMode
	{
		 get { } //Length: 120
		 set { } //Length: 128
	}

	public Transform probeAnchor
	{
		 get { } //Length: 148
		 set { } //Length: 180
	}

	public bool receiveShadows
	{
		 get { } //Length: 120
		 set { } //Length: 128
	}

	public ReflectionProbeUsage reflectionProbeUsage
	{
		 get { } //Length: 120
		 set { } //Length: 128
	}

	public ShadowCastingMode shadowCastingMode
	{
		 get { } //Length: 120
		 set { } //Length: 128
	}

	public Material sharedMaterial
	{
		 get { } //Length: 4
	}

	public Material[] sharedMaterials
	{
		 get { } //Length: 4
		 set { } //Length: 4
	}

	internal int sortingGroupID
	{
		internal get { } //Length: 120
	}

	internal int sortingGroupOrder
	{
		internal get { } //Length: 120
	}

	public int sortingLayerID
	{
		 get { } //Length: 120
		 set { } //Length: 128
	}

	public int sortingOrder
	{
		 get { } //Length: 120
		 set { } //Length: 128
	}

	public Renderer() { }

	[FreeFunction(Name = "RendererScripting::GetWorldBounds", HasExplicitThis = True)]
	public Bounds get_bounds() { }

	private static void get_bounds_Injected(IntPtr _unity_self, out Bounds ret) { }

	public bool get_enabled() { }

	private static bool get_enabled_Injected(IntPtr _unity_self) { }

	[NativeName("IsVisibleInScene")]
	public bool get_isVisible() { }

	private static bool get_isVisible_Injected(IntPtr _unity_self) { }

	public LightProbeUsage get_lightProbeUsage() { }

	private static LightProbeUsage get_lightProbeUsage_Injected(IntPtr _unity_self) { }

	public Material get_material() { }

	public MotionVectorGenerationMode get_motionVectorGenerationMode() { }

	private static MotionVectorGenerationMode get_motionVectorGenerationMode_Injected(IntPtr _unity_self) { }

	public Transform get_probeAnchor() { }

	private static IntPtr get_probeAnchor_Injected(IntPtr _unity_self) { }

	public bool get_receiveShadows() { }

	private static bool get_receiveShadows_Injected(IntPtr _unity_self) { }

	public ReflectionProbeUsage get_reflectionProbeUsage() { }

	private static ReflectionProbeUsage get_reflectionProbeUsage_Injected(IntPtr _unity_self) { }

	public ShadowCastingMode get_shadowCastingMode() { }

	private static ShadowCastingMode get_shadowCastingMode_Injected(IntPtr _unity_self) { }

	public Material get_sharedMaterial() { }

	public Material[] get_sharedMaterials() { }

	internal int get_sortingGroupID() { }

	private static int get_sortingGroupID_Injected(IntPtr _unity_self) { }

	internal int get_sortingGroupOrder() { }

	private static int get_sortingGroupOrder_Injected(IntPtr _unity_self) { }

	public int get_sortingLayerID() { }

	private static int get_sortingLayerID_Injected(IntPtr _unity_self) { }

	public int get_sortingOrder() { }

	private static int get_sortingOrder_Injected(IntPtr _unity_self) { }

	[FreeFunction(Name = "RendererScripting::GetMaterial", HasExplicitThis = True)]
	private Material GetMaterial() { }

	private static IntPtr GetMaterial_Injected(IntPtr _unity_self) { }

	public void GetPropertyBlock(MaterialPropertyBlock properties, int materialIndex) { }

	public void GetPropertyBlock(MaterialPropertyBlock properties) { }

	[FreeFunction(Name = "RendererScripting::GetSharedMaterial", HasExplicitThis = True)]
	private Material GetSharedMaterial() { }

	private static IntPtr GetSharedMaterial_Injected(IntPtr _unity_self) { }

	[NativeName("GetMaterialArray")]
	private Material[] GetSharedMaterialArray() { }

	private static Material[] GetSharedMaterialArray_Injected(IntPtr _unity_self) { }

	[FreeFunction(Name = "RendererScripting::HasPropertyBlock", HasExplicitThis = True)]
	public bool HasPropertyBlock() { }

	private static bool HasPropertyBlock_Injected(IntPtr _unity_self) { }

	[FreeFunction(Name = "RendererScripting::GetPropertyBlock", HasExplicitThis = True)]
	internal void Internal_GetPropertyBlock(MaterialPropertyBlock dest) { }

	private static void Internal_GetPropertyBlock_Injected(IntPtr _unity_self, IntPtr dest) { }

	[FreeFunction(Name = "RendererScripting::GetPropertyBlockMaterialIndex", HasExplicitThis = True)]
	internal void Internal_GetPropertyBlockMaterialIndex(MaterialPropertyBlock dest, int materialIndex) { }

	private static void Internal_GetPropertyBlockMaterialIndex_Injected(IntPtr _unity_self, IntPtr dest, int materialIndex) { }

	[FreeFunction(Name = "RendererScripting::SetPropertyBlock", HasExplicitThis = True)]
	internal void Internal_SetPropertyBlock(MaterialPropertyBlock properties) { }

	private static void Internal_SetPropertyBlock_Injected(IntPtr _unity_self, IntPtr properties) { }

	[FreeFunction(Name = "RendererScripting::SetPropertyBlockMaterialIndex", HasExplicitThis = True)]
	internal void Internal_SetPropertyBlockMaterialIndex(MaterialPropertyBlock properties, int materialIndex) { }

	private static void Internal_SetPropertyBlockMaterialIndex_Injected(IntPtr _unity_self, IntPtr properties, int materialIndex) { }

	public void set_enabled(bool value) { }

	private static void set_enabled_Injected(IntPtr _unity_self, bool value) { }

	public void set_lightProbeUsage(LightProbeUsage value) { }

	private static void set_lightProbeUsage_Injected(IntPtr _unity_self, LightProbeUsage value) { }

	[NativeName("SetLocalAABB")]
	public void set_localBounds(Bounds value) { }

	private static void set_localBounds_Injected(IntPtr _unity_self, in Bounds value) { }

	public void set_material(Material value) { }

	public void set_materials(Material[] value) { }

	public void set_motionVectorGenerationMode(MotionVectorGenerationMode value) { }

	private static void set_motionVectorGenerationMode_Injected(IntPtr _unity_self, MotionVectorGenerationMode value) { }

	public void set_probeAnchor(Transform value) { }

	private static void set_probeAnchor_Injected(IntPtr _unity_self, IntPtr value) { }

	public void set_receiveShadows(bool value) { }

	private static void set_receiveShadows_Injected(IntPtr _unity_self, bool value) { }

	public void set_reflectionProbeUsage(ReflectionProbeUsage value) { }

	private static void set_reflectionProbeUsage_Injected(IntPtr _unity_self, ReflectionProbeUsage value) { }

	public void set_shadowCastingMode(ShadowCastingMode value) { }

	private static void set_shadowCastingMode_Injected(IntPtr _unity_self, ShadowCastingMode value) { }

	public void set_sharedMaterials(Material[] value) { }

	public void set_sortingLayerID(int value) { }

	private static void set_sortingLayerID_Injected(IntPtr _unity_self, int value) { }

	public void set_sortingOrder(int value) { }

	private static void set_sortingOrder_Injected(IntPtr _unity_self, int value) { }

	[FreeFunction(Name = "RendererScripting::SetMaterial", HasExplicitThis = True)]
	private void SetMaterial(Material m) { }

	private static void SetMaterial_Injected(IntPtr _unity_self, IntPtr m) { }

	private void SetMaterialArray(Material[] m) { }

	[FreeFunction(Name = "RendererScripting::SetMaterialArray", HasExplicitThis = True)]
	private void SetMaterialArray(Material[] m, int length) { }

	private static void SetMaterialArray_Injected(IntPtr _unity_self, Material[] m, int length) { }

	public void SetPropertyBlock(MaterialPropertyBlock properties) { }

	public void SetPropertyBlock(MaterialPropertyBlock properties, int materialIndex) { }

}


namespace UnityEngine.Rendering;

public abstract class RenderPipelineAsset : ScriptableObject
{
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private readonly bool <requiresCompatibleRenderPipelineGlobalSettings>k__BackingField; //Field offset: 0x18

	public override Shader autodeskInteractiveMaskedShader
	{
		 get { } //Length: 8
	}

	public override Shader autodeskInteractiveShader
	{
		 get { } //Length: 8
	}

	public override Shader autodeskInteractiveTransparentShader
	{
		 get { } //Length: 8
	}

	public override Material default2DMaskMaterial
	{
		 get { } //Length: 8
	}

	public override Material default2DMaterial
	{
		 get { } //Length: 8
	}

	public override Material defaultLineMaterial
	{
		 get { } //Length: 8
	}

	public override Material defaultMaterial
	{
		 get { } //Length: 8
	}

	public override Material defaultParticleMaterial
	{
		 get { } //Length: 8
	}

	public override Shader defaultShader
	{
		 get { } //Length: 8
	}

	public override Shader defaultSpeedTree7Shader
	{
		 get { } //Length: 8
	}

	public override Shader defaultSpeedTree8Shader
	{
		 get { } //Length: 8
	}

	public override Shader defaultSpeedTree9Shader
	{
		 get { } //Length: 8
	}

	public override Material defaultTerrainMaterial
	{
		 get { } //Length: 8
	}

	public override Material defaultUIETC1SupportedMaterial
	{
		 get { } //Length: 8
	}

	public override Material defaultUIMaterial
	{
		 get { } //Length: 8
	}

	public override Material defaultUIOverdrawMaterial
	{
		 get { } //Length: 8
	}

	public override Type pipelineType
	{
		 get { } //Length: 112
	}

	internal string pipelineTypeFullName
	{
		internal get { } //Length: 72
	}

	[Obsolete("This property is obsolete. Use RenderingLayerMask API and Tags & Layers project settings instead. #from(23.3)", False)]
	public override String[] prefixedRenderingLayerMaskNames
	{
		 get { } //Length: 8
	}

	[Obsolete("This property is obsolete. Use RenderingLayerMask API and Tags & Layers project settings instead. #from(23.3)", False)]
	public override String[] renderingLayerMaskNames
	{
		 get { } //Length: 8
	}

	public override string renderPipelineShaderTag
	{
		 get { } //Length: 128
	}

	[Obsolete("This property is obsolete. Use pipelineType instead. #from(23.2)", False)]
	protected private override Type renderPipelineType
	{
		private get { } //Length: 112
	}

	protected private override bool requiresCompatibleRenderPipelineGlobalSettings
	{
		[CompilerGenerated]
		private get { } //Length: 8
	}

	public override Shader terrainDetailGrassBillboardShader
	{
		 get { } //Length: 8
	}

	public override Shader terrainDetailGrassShader
	{
		 get { } //Length: 8
	}

	public override Shader terrainDetailLitShader
	{
		 get { } //Length: 8
	}

	protected RenderPipelineAsset() { }

	protected abstract RenderPipeline CreatePipeline() { }

	protected override void EnsureGlobalSettings() { }

	public override Shader get_autodeskInteractiveMaskedShader() { }

	public override Shader get_autodeskInteractiveShader() { }

	public override Shader get_autodeskInteractiveTransparentShader() { }

	public override Material get_default2DMaskMaterial() { }

	public override Material get_default2DMaterial() { }

	public override Material get_defaultLineMaterial() { }

	public override Material get_defaultMaterial() { }

	public override Material get_defaultParticleMaterial() { }

	public override Shader get_defaultShader() { }

	public override Shader get_defaultSpeedTree7Shader() { }

	public override Shader get_defaultSpeedTree8Shader() { }

	public override Shader get_defaultSpeedTree9Shader() { }

	public override Material get_defaultTerrainMaterial() { }

	public override Material get_defaultUIETC1SupportedMaterial() { }

	public override Material get_defaultUIMaterial() { }

	public override Material get_defaultUIOverdrawMaterial() { }

	public override Type get_pipelineType() { }

	internal string get_pipelineTypeFullName() { }

	public override String[] get_prefixedRenderingLayerMaskNames() { }

	public override String[] get_renderingLayerMaskNames() { }

	public override string get_renderPipelineShaderTag() { }

	protected private override Type get_renderPipelineType() { }

	[CompilerGenerated]
	protected private override bool get_requiresCompatibleRenderPipelineGlobalSettings() { }

	public override Shader get_terrainDetailGrassBillboardShader() { }

	public override Shader get_terrainDetailGrassShader() { }

	public override Shader get_terrainDetailLitShader() { }

	internal RenderPipeline InternalCreatePipeline() { }

	protected override void OnDisable() { }

	protected override void OnValidate() { }

}


namespace Spine.Unity;

public class BlendModeMaterials
{
	internal class ReplacementMaterial
	{
		public string pageName; //Field offset: 0x10
		public Material material; //Field offset: 0x18

		public ReplacementMaterial() { }

	}

	[HideInInspector]
	[SerializeField]
	protected bool requiresBlendModeMaterials; //Field offset: 0x10
	public bool applyAdditiveMaterial; //Field offset: 0x11
	public List<ReplacementMaterial> additiveMaterials; //Field offset: 0x18
	public List<ReplacementMaterial> multiplyMaterials; //Field offset: 0x20
	public List<ReplacementMaterial> screenMaterials; //Field offset: 0x28

	public bool RequiresBlendModeMaterials
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public BlendModeMaterials() { }

	public void ApplyMaterials(SkeletonData skeletonData) { }

	protected AtlasRegion CloneAtlasRegionWithMaterial(AtlasRegion originalRegion, List<ReplacementMaterial> replacementMaterials) { }

	public bool get_RequiresBlendModeMaterials() { }

	public void set_RequiresBlendModeMaterials(bool value) { }

}


namespace Spine.Unity;

public class SpineAtlasRegion : PropertyAttribute
{
	public string atlasAssetField; //Field offset: 0x18

	public SpineAtlasRegion(string atlasAssetField = "") { }

}


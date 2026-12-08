namespace UnityEditor.Analytics;

[ExcludeFromDocs]
[RequiredByNativeCode(GenerateProxy = True)]
public class NavmeshBakingAnalytic : AnalyticsEventBase
{
	private bool new_nav_api; //Field offset: 0x2C
	private bool bake_at_runtime; //Field offset: 0x2D
	private int height_meshes_count; //Field offset: 0x30
	private int offmesh_links_count; //Field offset: 0x34

	public NavmeshBakingAnalytic() { }

	[RequiredByNativeCode]
	internal static NavmeshBakingAnalytic CreateNavmeshBakingAnalytic() { }

}


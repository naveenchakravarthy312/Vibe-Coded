namespace UnityEngine.Analytics;

[RequiredByNativeCode(GenerateProxy = True)]
internal class BatchRenderGroupUsageAnalytic : AnalyticsEventBase
{
	public int maxBRGInstance; //Field offset: 0x2C
	public int maxMeshCount; //Field offset: 0x30
	public int maxMaterialCount; //Field offset: 0x34
	public int maxDrawCommandBatch; //Field offset: 0x38

	public BatchRenderGroupUsageAnalytic() { }

	[RequiredByNativeCode]
	public static BatchRenderGroupUsageAnalytic CreateBatchRenderGroupUsageAnalytic() { }

}


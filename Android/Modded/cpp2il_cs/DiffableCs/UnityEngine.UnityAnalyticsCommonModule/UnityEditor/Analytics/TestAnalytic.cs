namespace UnityEditor.Analytics;

[ExcludeFromDocs]
[RequiredByNativeCode(GenerateProxy = True)]
internal class TestAnalytic : AnalyticsEventBase
{
	public int param; //Field offset: 0x2C

	public TestAnalytic() { }

	[RequiredByNativeCode]
	public static TestAnalytic CreateTestAnalytic() { }

}


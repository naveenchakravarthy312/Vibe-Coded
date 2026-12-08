namespace UnityEngine.Purchasing;

internal class BillingProgramReportingDetailsListener : AndroidJavaProxy
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass4_0
	{
		public AndroidJavaObject billingResult; //Field offset: 0x10
		public AndroidJavaObject billingProgramReportingDetails; //Field offset: 0x18
		public BillingProgramReportingDetailsListener <>4__this; //Field offset: 0x20

		public <>c__DisplayClass4_0() { }

		internal void <onCreateBillingProgramReportingDetailsResponse>b__0() { }

	}

	private const string k_AndroidBillingProgramReportingDetailsListenerClassName = "com.android.billingclient.api.BillingProgramReportingDetailsListener"; //Field offset: 0x0
	private readonly IUtil m_Util; //Field offset: 0x20
	private readonly Action<IGoogleBillingResult, String> m_OnCreateBillingProgramReportingDetailsResponseAction; //Field offset: 0x28

	internal BillingProgramReportingDetailsListener(Action<IGoogleBillingResult, String> onCreateBillingProgramReportingDetailsResponseAction, IUtil util) { }

	[Preserve]
	public void onCreateBillingProgramReportingDetailsResponse(AndroidJavaObject billingResult, AndroidJavaObject billingProgramReportingDetails) { }

}


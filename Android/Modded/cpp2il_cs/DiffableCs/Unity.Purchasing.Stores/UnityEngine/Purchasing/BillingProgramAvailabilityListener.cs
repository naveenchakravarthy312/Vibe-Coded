namespace UnityEngine.Purchasing;

internal class BillingProgramAvailabilityListener : AndroidJavaProxy
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass4_0
	{
		public BillingProgramAvailabilityListener <>4__this; //Field offset: 0x10
		public AndroidJavaObject billingResult; //Field offset: 0x18
		public AndroidJavaObject billingProgramAvailabilityDetails; //Field offset: 0x20

		public <>c__DisplayClass4_0() { }

		internal void <onBillingProgramAvailabilityResponse>b__0() { }

	}

	private const string k_AndroidBillingProgramAvailabilityListenerClassName = "com.android.billingclient.api.BillingProgramAvailabilityListener"; //Field offset: 0x0
	private readonly IUtil m_Util; //Field offset: 0x20
	private readonly Action<IGoogleBillingResult> m_OnBillingProgramAvailabilityResponseAction; //Field offset: 0x28

	internal BillingProgramAvailabilityListener(Action<IGoogleBillingResult> onBillingProgramAvailabilityResponseAction, IUtil util) { }

	[Preserve]
	public void onBillingProgramAvailabilityResponse(AndroidJavaObject billingResult, AndroidJavaObject billingProgramAvailabilityDetails) { }

}


namespace UnityEngine.Purchasing;

internal class LaunchExternalLinkResponseListener : AndroidJavaProxy
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass4_0
	{
		public LaunchExternalLinkResponseListener <>4__this; //Field offset: 0x10
		public AndroidJavaObject billingResult; //Field offset: 0x18

		public <>c__DisplayClass4_0() { }

		internal void <onLaunchExternalLinkResponse>b__0() { }

	}

	private const string k_AndroidLaunchExternalLinkResponseListenerClassName = "com.android.billingclient.api.LaunchExternalLinkResponseListener"; //Field offset: 0x0
	private readonly IUtil m_Util; //Field offset: 0x20
	private readonly Action<IGoogleBillingResult> m_OnBillingProgramAvailabilityResponseAction; //Field offset: 0x28

	internal LaunchExternalLinkResponseListener(Action<IGoogleBillingResult> onLaunchExternalLinkResponseAction, IUtil util) { }

	[Preserve]
	public void onLaunchExternalLinkResponse(AndroidJavaObject billingResult) { }

}


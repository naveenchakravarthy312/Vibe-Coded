namespace UnityEngine.Purchasing.GoogleBilling.Models;

internal class ExternalBillingProgramClientInternal : BillingClientBase, IExternalBillingProgramClientInternal, IBillingClientBase
{
	private const int k_EXTERNAL_CONTENT_LINK = 1; //Field offset: 0x0
	private const string k_BillingProgramReportingDetailsParamsClassName = "com.android.billingclient.api.BillingProgramReportingDetailsParams"; //Field offset: 0x0
	private const string k_LaunchExternalLinkParamsClassName = "com.android.billingclient.api.LaunchExternalLinkParams"; //Field offset: 0x0
	private const string k_AndroidUriClassName = "android.net.Uri"; //Field offset: 0x0
	private static AndroidJavaClass s_BillingProgramReportingDetailsParamsClass; //Field offset: 0x0
	private static AndroidJavaClass s_LaunchExternalLinkParamsClass; //Field offset: 0x8
	private static AndroidJavaClass s_AndroidUriClass; //Field offset: 0x10

	[Preserve]
	internal ExternalBillingProgramClientInternal(IUtil util, ITelemetryDiagnostics telemetryDiagnostics) { }

	public override void CreateBillingProgramReportingDetailsAsync(Action<IGoogleBillingResult, String> onCreateBillingProgramReportingDetailsResponse) { }

	private static AndroidJavaClass GetAndroidUriClass() { }

	private static AndroidJavaClass GetBillingProgramReportingDetailsParamsClass() { }

	private static AndroidJavaClass GetLaunchExternalLinkParamsClass() { }

	public override void IsBillingProgramAvailableAsync(Action<IGoogleBillingResult> onBillingProgramAvailabilityResponse) { }

	public override void LaunchExternalLink(string externalLinkUrl, Action<IGoogleBillingResult> onLaunchExternalLinkResponse, LinkType linkType, LaunchMode launchMode) { }

	private AndroidJavaObject launchExternalLinkParams(string externalLinkUrl, LinkType linkType, LaunchMode launchMode) { }

}


namespace UnityEngine.Purchasing.GoogleBilling.Interfaces;

internal interface IExternalBillingProgramClientInternal : IBillingClientBase
{

	public void CreateBillingProgramReportingDetailsAsync(Action<IGoogleBillingResult, String> onCreateBillingProgramReportingDetailsResponse) { }

	public void IsBillingProgramAvailableAsync(Action<IGoogleBillingResult> onBillingProgramAvailabilityResponse) { }

	public void LaunchExternalLink(string externalLinkUrl, Action<IGoogleBillingResult> onLaunchExternalLinkResponse, LinkType linkType, LaunchMode launchMode) { }

}


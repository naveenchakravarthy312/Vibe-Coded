namespace UnityEngine.Purchasing.GoogleBilling.Models;

[Nullable(0)]
[NullableContext(1)]
public class ExternalBillingProgramClient
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass10_0
	{
		[Nullable(0)]
		public TaskCompletionSource<BillingProgramReportingDetails> taskCompletion; //Field offset: 0x10

		public <>c__DisplayClass10_0() { }

		[NullableContext(0)]
		internal void <CreateBillingProgramReportingDetailsAsync>b__0(IGoogleBillingResult googleBillingResult, string externalTransactionToken) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass8_0
	{
		[Nullable(0)]
		public TaskCompletionSource<GoogleBillingResponseCode> taskCompletion; //Field offset: 0x10

		public <>c__DisplayClass8_0() { }

		[NullableContext(0)]
		internal void <IsBillingProgramAvailableAsync>b__0(IGoogleBillingResult googleBillingResult) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass9_0
	{
		[Nullable(0)]
		public TaskCompletionSource<GoogleBillingResponseCode> taskCompletion; //Field offset: 0x10

		public <>c__DisplayClass9_0() { }

		[NullableContext(0)]
		internal void <LaunchExternalLink>b__0(IGoogleBillingResult googleBillingResult) { }

	}

	private readonly IExternalBillingProgramClientInternal billingClient; //Field offset: 0x10
	private readonly IUtil m_Util; //Field offset: 0x18

	public ExternalBillingProgramClient() { }

	internal ExternalBillingProgramClient(IBillingClientFactory factory, IUtil util) { }

	public Task<BillingProgramReportingDetails> CreateBillingProgramReportingDetailsAsync() { }

	public void EndConnection() { }

	public GoogleBillingConnectionState GetConnectionState() { }

	public Task<GoogleBillingResponseCode> IsBillingProgramAvailableAsync() { }

	public bool IsReady() { }

	public Task<GoogleBillingResponseCode> LaunchExternalLink(string externalLinkUrl, LinkType linkType, LaunchMode launchMode) { }

	[NullableContext(2)]
	public void StartConnection(Action onConnected = null, Action<GoogleBillingResponseCode> onDisconnected = null) { }

}


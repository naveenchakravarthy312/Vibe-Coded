namespace UnityEngine.Purchasing;

internal class GooglePlayStoreConnectionUseCase : IGooglePlayStoreConnectionUseCase
{
	private readonly IBillingClient m_BillingClient; //Field offset: 0x10

	[Preserve]
	public GooglePlayStoreConnectionUseCase(IBillingClient billingClient) { }

	public override void EndConnection() { }

}


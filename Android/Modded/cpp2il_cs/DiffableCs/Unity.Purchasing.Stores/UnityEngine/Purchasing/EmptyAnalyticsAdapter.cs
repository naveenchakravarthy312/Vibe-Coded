namespace UnityEngine.Purchasing;

[Preserve]
internal class EmptyAnalyticsAdapter : IAnalyticsAdapter
{

	public EmptyAnalyticsAdapter() { }

	public override void SendTransactionEvent(CartItem item, string receipt) { }

	public override void SendTransactionFailedEvent(PurchaseFailureDescription failureDescription) { }

}


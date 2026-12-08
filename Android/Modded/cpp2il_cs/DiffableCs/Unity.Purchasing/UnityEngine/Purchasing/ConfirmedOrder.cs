namespace UnityEngine.Purchasing;

[Nullable(0)]
[NullableContext(1)]
public class ConfirmedOrder : Order
{

	public ConfirmedOrder(ICart cart, IOrderInfo info) { }

	internal ConfirmedOrder(ICart cart, IOrderInfo info, IAppleTransactionSubscriptionInfo subscriptionInfo) { }

	internal ConfirmedOrder(PendingOrder pendingOrder) { }

	private List<IPurchasedProductInfo> FillPurchasedProductInfo(IAppleTransactionSubscriptionInfo appleTransactionSubscriptionInfo = null) { }

}


namespace UnityEngine.Purchasing;

[Nullable(0)]
[NullableContext(1)]
public class PendingOrder : Order
{

	public PendingOrder(ICart cart, IOrderInfo info) { }

	internal PendingOrder(ICart cart, IOrderInfo info, IAppleTransactionSubscriptionInfo subscriptionInfo) { }

	private List<IPurchasedProductInfo> FillPurchasedProductInfo(IAppleTransactionSubscriptionInfo appleTransactionSubscriptionInfo = null) { }

}


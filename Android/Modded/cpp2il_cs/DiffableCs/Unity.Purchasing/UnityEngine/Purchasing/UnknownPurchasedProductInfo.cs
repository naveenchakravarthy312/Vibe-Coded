namespace UnityEngine.Purchasing;

internal class UnknownPurchasedProductInfo : IPurchasedProductInfo
{

	[Nullable(1)]
	public override string productId
	{
		[NullableContext(1)]
		 get { } //Length: 64
	}

	[Nullable(2)]
	public override SubscriptionInfo subscriptionInfo
	{
		[NullableContext(2)]
		 get { } //Length: 8
	}

	public UnknownPurchasedProductInfo() { }

	[NullableContext(1)]
	public override string get_productId() { }

	[NullableContext(2)]
	public override SubscriptionInfo get_subscriptionInfo() { }

}


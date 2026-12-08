namespace UnityEngine.Purchasing;

[NullableContext(2)]
internal interface IAppleTransactionSubscriptionInfo
{

	public Nullable<DateTime> ExpirationDate
	{
		 get { } //Length: 0
	}

	public Nullable<Boolean> IsFree
	{
		 get { } //Length: 0
	}

	public string OfferId
	{
		 get { } //Length: 0
	}

	public OfferType OfferType
	{
		 get { } //Length: 0
	}

	public AppleStoreProductType ProductType
	{
		 get { } //Length: 0
	}

	public Nullable<DateTime> PurchaseDate
	{
		 get { } //Length: 0
	}

	public string RenewalProductId
	{
		 get { } //Length: 0
	}

	public Nullable<DateTime> RevocationDate
	{
		 get { } //Length: 0
	}

	public Nullable<DateTime> get_ExpirationDate() { }

	public Nullable<Boolean> get_IsFree() { }

	public string get_OfferId() { }

	public OfferType get_OfferType() { }

	public AppleStoreProductType get_ProductType() { }

	public Nullable<DateTime> get_PurchaseDate() { }

	public string get_RenewalProductId() { }

	public Nullable<DateTime> get_RevocationDate() { }

}


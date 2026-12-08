namespace UnityEngine.Purchasing;

[Nullable(0)]
[NullableContext(2)]
internal class AppleTransactionSubscriptionInfo : IAppleTransactionSubscriptionInfo
{
	[CompilerGenerated]
	private readonly OfferType <OfferType>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	private readonly string <OfferId>k__BackingField; //Field offset: 0x18
	[CompilerGenerated]
	private readonly Nullable<Boolean> <IsFree>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	private readonly Nullable<DateTime> <ExpirationDate>k__BackingField; //Field offset: 0x28
	[CompilerGenerated]
	private readonly Nullable<DateTime> <RevocationDate>k__BackingField; //Field offset: 0x38
	[CompilerGenerated]
	private readonly Nullable<DateTime> <PurchaseDate>k__BackingField; //Field offset: 0x48
	[CompilerGenerated]
	private readonly AppleStoreProductType <ProductType>k__BackingField; //Field offset: 0x58
	[CompilerGenerated]
	private readonly string <RenewalProductId>k__BackingField; //Field offset: 0x60

	public override Nullable<DateTime> ExpirationDate
	{
		[CompilerGenerated]
		 get { } //Length: 12
	}

	public override Nullable<Boolean> IsFree
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override string OfferId
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override OfferType OfferType
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override AppleStoreProductType ProductType
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override Nullable<DateTime> PurchaseDate
	{
		[CompilerGenerated]
		 get { } //Length: 12
	}

	public override string RenewalProductId
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override Nullable<DateTime> RevocationDate
	{
		[CompilerGenerated]
		 get { } //Length: 12
	}

	[NullableContext(1)]
	internal AppleTransactionSubscriptionInfo(OfferType offerType, string offerId, Nullable<Boolean> isFree, Nullable<DateTime> expirationDate, Nullable<DateTime> revocationDate, Nullable<DateTime> purchaseDate, AppleStoreProductType productType, string renewalProductId) { }

	[CompilerGenerated]
	public override Nullable<DateTime> get_ExpirationDate() { }

	[CompilerGenerated]
	public override Nullable<Boolean> get_IsFree() { }

	[CompilerGenerated]
	public override string get_OfferId() { }

	[CompilerGenerated]
	public override OfferType get_OfferType() { }

	[CompilerGenerated]
	public override AppleStoreProductType get_ProductType() { }

	[CompilerGenerated]
	public override Nullable<DateTime> get_PurchaseDate() { }

	[CompilerGenerated]
	public override string get_RenewalProductId() { }

	[CompilerGenerated]
	public override Nullable<DateTime> get_RevocationDate() { }

}


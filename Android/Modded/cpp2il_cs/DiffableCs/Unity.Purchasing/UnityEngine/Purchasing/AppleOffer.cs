namespace UnityEngine.Purchasing;

internal class AppleOffer : IAppleOffer
{
	[CompilerGenerated]
	private readonly AppleOfferType <OfferType>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	private readonly string <Identifier>k__BackingField; //Field offset: 0x18
	[CompilerGenerated]
	private readonly ApplePaymentMode <PaymentMode>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	private readonly Nullable<Decimal> <Price>k__BackingField; //Field offset: 0x28
	[CompilerGenerated]
	private readonly string <DisplayPrice>k__BackingField; //Field offset: 0x40
	[CompilerGenerated]
	private readonly TimeSpanUnits <Period>k__BackingField; //Field offset: 0x48
	[CompilerGenerated]
	private readonly Nullable<SubscriptionPeriodUnit> <PeriodUnit>k__BackingField; //Field offset: 0x50
	[CompilerGenerated]
	private readonly Nullable<Int32> <PeriodNumberOfUnits>k__BackingField; //Field offset: 0x58
	[CompilerGenerated]
	private readonly Nullable<Int32> <PeriodCount>k__BackingField; //Field offset: 0x60

	public override string DisplayPrice
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override string Identifier
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override AppleOfferType OfferType
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override ApplePaymentMode PaymentMode
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override TimeSpanUnits Period
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override Nullable<Int32> PeriodCount
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override Nullable<Int32> PeriodNumberOfUnits
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override Nullable<SubscriptionPeriodUnit> PeriodUnit
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override Nullable<Decimal> Price
	{
		[CompilerGenerated]
		 get { } //Length: 20
	}

	internal AppleOffer(AppleOfferType offerType, string identifier, ApplePaymentMode paymentMode, Nullable<Decimal> price, string displayPrice, TimeSpanUnits period, Nullable<SubscriptionPeriodUnit> periodUnit, Nullable<Int32> periodNumberOfUnits, Nullable<Int32> periodCount) { }

	[CompilerGenerated]
	public override string get_DisplayPrice() { }

	[CompilerGenerated]
	public override string get_Identifier() { }

	[CompilerGenerated]
	public override AppleOfferType get_OfferType() { }

	[CompilerGenerated]
	public override ApplePaymentMode get_PaymentMode() { }

	[CompilerGenerated]
	public override TimeSpanUnits get_Period() { }

	[CompilerGenerated]
	public override Nullable<Int32> get_PeriodCount() { }

	[CompilerGenerated]
	public override Nullable<Int32> get_PeriodNumberOfUnits() { }

	[CompilerGenerated]
	public override Nullable<SubscriptionPeriodUnit> get_PeriodUnit() { }

	[CompilerGenerated]
	public override Nullable<Decimal> get_Price() { }

}


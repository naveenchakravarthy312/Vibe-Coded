namespace UnityEngine.Purchasing;

internal interface IAppleOffer
{

	public string DisplayPrice
	{
		 get { } //Length: 0
	}

	public string Identifier
	{
		 get { } //Length: 0
	}

	public AppleOfferType OfferType
	{
		 get { } //Length: 0
	}

	public ApplePaymentMode PaymentMode
	{
		 get { } //Length: 0
	}

	public TimeSpanUnits Period
	{
		 get { } //Length: 0
	}

	public Nullable<Int32> PeriodCount
	{
		 get { } //Length: 0
	}

	public Nullable<Int32> PeriodNumberOfUnits
	{
		 get { } //Length: 0
	}

	public Nullable<SubscriptionPeriodUnit> PeriodUnit
	{
		 get { } //Length: 0
	}

	public Nullable<Decimal> Price
	{
		 get { } //Length: 0
	}

	public string get_DisplayPrice() { }

	public string get_Identifier() { }

	public AppleOfferType get_OfferType() { }

	public ApplePaymentMode get_PaymentMode() { }

	public TimeSpanUnits get_Period() { }

	public Nullable<Int32> get_PeriodCount() { }

	public Nullable<Int32> get_PeriodNumberOfUnits() { }

	public Nullable<SubscriptionPeriodUnit> get_PeriodUnit() { }

	public Nullable<Decimal> get_Price() { }

}


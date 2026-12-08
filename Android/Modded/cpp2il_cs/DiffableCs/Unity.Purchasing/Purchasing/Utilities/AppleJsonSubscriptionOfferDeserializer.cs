namespace Purchasing.Utilities;

[Nullable(0)]
[NullableContext(1)]
internal class AppleJsonSubscriptionOfferDeserializer
{

	public AppleJsonSubscriptionOfferDeserializer() { }

	internal IAppleOffer AppleOfferInfoResponseToOffer(AppleOfferInfoResponse response) { }

	[NullableContext(2)]
	private TimeSpanUnits CreateTimeSpanFromApplePeriod(SubscriptionPeriodUnit periodUnit, Nullable<Int64> periodValue) { }

	internal AppleOfferInfoResponse DeserializeAppleOfferInfoResponse(Dictionary<String, Object> data) { }

	[NullableContext(2)]
	private AppleOfferType OfferTypeFromString(string offerTypeString) { }

	internal SubscriptionPeriodUnit ParseSubscriptionPeriodUnit(string periodUnit) { }

	[NullableContext(2)]
	private ApplePaymentMode PaymentModeFromString(string paymentModeString) { }

}


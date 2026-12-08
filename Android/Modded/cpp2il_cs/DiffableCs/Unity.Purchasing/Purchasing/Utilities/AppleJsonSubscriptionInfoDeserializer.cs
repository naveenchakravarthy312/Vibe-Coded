namespace Purchasing.Utilities;

[Nullable(0)]
[NullableContext(1)]
internal class AppleJsonSubscriptionInfoDeserializer
{

	public AppleJsonSubscriptionInfoDeserializer() { }

	internal IAppleSubscriptionInfo AppleSubscriptionInfoResponseToSubscriptionInfo(AppleSubscriptionInfoResponse response) { }

	internal AppleSubscriptionInfoResponse DeserializeAppleSubscriptionInfoResponse(Dictionary<String, Object> data) { }

	private Nullable<AppleOfferInfoResponse> GetIntroductoryOffer(Dictionary<String, Object> data) { }

	private List<AppleOfferInfoResponse> GetPromotionalOffers(Dictionary<String, Object> data) { }

}


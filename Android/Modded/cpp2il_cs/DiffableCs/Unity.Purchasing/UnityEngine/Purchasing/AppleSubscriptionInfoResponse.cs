namespace UnityEngine.Purchasing;

internal struct AppleSubscriptionInfoResponse
{
	public Nullable<AppleOfferInfoResponse> introductoryOffer; //Field offset: 0x0
	public IList<AppleOfferInfoResponse> promotionalOffers; //Field offset: 0x68

	internal AppleSubscriptionInfoResponse(Nullable<AppleOfferInfoResponse> introductoryOffer, IList<AppleOfferInfoResponse> promotionalOffers) { }

}


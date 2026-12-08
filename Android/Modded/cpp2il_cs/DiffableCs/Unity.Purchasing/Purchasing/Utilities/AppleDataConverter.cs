namespace Purchasing.Utilities;

[Nullable(0)]
[NullableContext(1)]
internal class AppleDataConverter
{

	public AppleDataConverter() { }

	internal Dictionary<String, IAppleSubscriptionInfo> ConvertAppleProductDetailsResponseToSubscriptionInfoMap(AppleProductDetailsResponse appleProductDetailsResponse) { }

	internal IAppleSubscriptionInfo ConvertAppleSubscriptionInfoResponseToSubscriptionInfo(AppleSubscriptionInfoResponse response) { }

	[NullableContext(2)]
	internal Nullable<AppleIntroOfferDTO> ConvertOfferToIntroOfferDTO(IAppleOffer offer) { }

	internal Dictionary<String, String> ConvertSubscriptionInfoMapToIntroOfferDictionary(Dictionary<String, IAppleSubscriptionInfo> infoMap) { }

}


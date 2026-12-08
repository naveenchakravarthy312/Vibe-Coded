namespace UnityEngine.Purchasing;

internal interface IAppleSubscriptionInfo
{

	public IAppleOffer IntroductoryOffer
	{
		 get { } //Length: 0
	}

	public ReadOnlyCollection<IAppleOffer> PromotionalOffers
	{
		 get { } //Length: 0
	}

	public IAppleOffer get_IntroductoryOffer() { }

	public ReadOnlyCollection<IAppleOffer> get_PromotionalOffers() { }

}


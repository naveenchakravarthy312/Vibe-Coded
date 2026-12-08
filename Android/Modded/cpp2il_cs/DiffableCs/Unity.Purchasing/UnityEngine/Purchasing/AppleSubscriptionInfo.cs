namespace UnityEngine.Purchasing;

internal class AppleSubscriptionInfo : IAppleSubscriptionInfo
{
	[CompilerGenerated]
	private readonly IAppleOffer <IntroductoryOffer>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	private readonly ReadOnlyCollection<IAppleOffer> <PromotionalOffers>k__BackingField; //Field offset: 0x18

	public override IAppleOffer IntroductoryOffer
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override ReadOnlyCollection<IAppleOffer> PromotionalOffers
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	internal AppleSubscriptionInfo(IAppleOffer introductoryOffer, ReadOnlyCollection<IAppleOffer> promotionalOffers) { }

	[CompilerGenerated]
	public override IAppleOffer get_IntroductoryOffer() { }

	[CompilerGenerated]
	public override ReadOnlyCollection<IAppleOffer> get_PromotionalOffers() { }

}


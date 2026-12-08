namespace Firebase.Analytics;

public static class FirebaseAnalytics
{
	public static string EventAdImpression; //Field offset: 0x0
	public static string EventAddPaymentInfo; //Field offset: 0x8
	public static string EventAddShippingInfo; //Field offset: 0x10
	public static string EventAddToCart; //Field offset: 0x18
	public static string EventAddToWishlist; //Field offset: 0x20
	public static string EventAppOpen; //Field offset: 0x28
	public static string EventBeginCheckout; //Field offset: 0x30
	public static string EventCampaignDetails; //Field offset: 0x38
	public static string EventEarnVirtualCurrency; //Field offset: 0x40
	public static string EventGenerateLead; //Field offset: 0x48
	public static string EventJoinGroup; //Field offset: 0x50
	public static string EventLevelEnd; //Field offset: 0x58
	public static string EventLevelStart; //Field offset: 0x60
	public static string EventLevelUp; //Field offset: 0x68
	public static string EventLogin; //Field offset: 0x70
	public static string EventPostScore; //Field offset: 0x78
	public static string EventPurchase; //Field offset: 0x80
	public static string EventRefund; //Field offset: 0x88
	public static string EventRemoveFromCart; //Field offset: 0x90
	public static string EventScreenView; //Field offset: 0x98
	public static string EventSearch; //Field offset: 0xA0
	public static string EventSelectContent; //Field offset: 0xA8
	public static string EventSelectItem; //Field offset: 0xB0
	public static string EventSelectPromotion; //Field offset: 0xB8
	public static string EventShare; //Field offset: 0xC0
	public static string EventSignUp; //Field offset: 0xC8
	public static string EventSpendVirtualCurrency; //Field offset: 0xD0
	public static string EventTutorialBegin; //Field offset: 0xD8
	public static string EventTutorialComplete; //Field offset: 0xE0
	public static string EventUnlockAchievement; //Field offset: 0xE8
	public static string EventViewCart; //Field offset: 0xF0
	public static string EventViewItem; //Field offset: 0xF8
	public static string EventViewItemList; //Field offset: 0x100
	public static string EventViewPromotion; //Field offset: 0x108
	public static string EventViewSearchResults; //Field offset: 0x110
	public static string ParameterAchievementID; //Field offset: 0x118
	public static string ParameterAdFormat; //Field offset: 0x120
	public static string ParameterAdNetworkClickID; //Field offset: 0x128
	public static string ParameterAdPlatform; //Field offset: 0x130
	public static string ParameterAdSource; //Field offset: 0x138
	public static string ParameterAdUnitName; //Field offset: 0x140
	public static string ParameterAffiliation; //Field offset: 0x148
	public static string ParameterCP1; //Field offset: 0x150
	public static string ParameterCampaign; //Field offset: 0x158
	public static string ParameterCampaignID; //Field offset: 0x160
	public static string ParameterCharacter; //Field offset: 0x168
	public static string ParameterContent; //Field offset: 0x170
	public static string ParameterContentType; //Field offset: 0x178
	public static string ParameterCoupon; //Field offset: 0x180
	public static string ParameterCreativeFormat; //Field offset: 0x188
	public static string ParameterCreativeName; //Field offset: 0x190
	public static string ParameterCreativeSlot; //Field offset: 0x198
	public static string ParameterCurrency; //Field offset: 0x1A0
	public static string ParameterDestination; //Field offset: 0x1A8
	public static string ParameterDiscount; //Field offset: 0x1B0
	public static string ParameterEndDate; //Field offset: 0x1B8
	public static string ParameterExtendSession; //Field offset: 0x1C0
	public static string ParameterFlightNumber; //Field offset: 0x1C8
	public static string ParameterGroupID; //Field offset: 0x1D0
	public static string ParameterIndex; //Field offset: 0x1D8
	public static string ParameterItemBrand; //Field offset: 0x1E0
	public static string ParameterItemCategory; //Field offset: 0x1E8
	public static string ParameterItemCategory2; //Field offset: 0x1F0
	public static string ParameterItemCategory3; //Field offset: 0x1F8
	public static string ParameterItemCategory4; //Field offset: 0x200
	public static string ParameterItemCategory5; //Field offset: 0x208
	public static string ParameterItemID; //Field offset: 0x210
	public static string ParameterItemListID; //Field offset: 0x218
	public static string ParameterItemListName; //Field offset: 0x220
	public static string ParameterItemName; //Field offset: 0x228
	public static string ParameterItemVariant; //Field offset: 0x230
	public static string ParameterItems; //Field offset: 0x238
	public static string ParameterLevel; //Field offset: 0x240
	public static string ParameterLevelName; //Field offset: 0x248
	public static string ParameterLocation; //Field offset: 0x250
	public static string ParameterLocationID; //Field offset: 0x258
	public static string ParameterMarketingTactic; //Field offset: 0x260
	public static string ParameterMedium; //Field offset: 0x268
	public static string ParameterMethod; //Field offset: 0x270
	public static string ParameterNumberOfNights; //Field offset: 0x278
	public static string ParameterNumberOfPassengers; //Field offset: 0x280
	public static string ParameterNumberOfRooms; //Field offset: 0x288
	public static string ParameterOrigin; //Field offset: 0x290
	public static string ParameterPaymentType; //Field offset: 0x298
	public static string ParameterPrice; //Field offset: 0x2A0
	public static string ParameterPromotionID; //Field offset: 0x2A8
	public static string ParameterPromotionName; //Field offset: 0x2B0
	public static string ParameterQuantity; //Field offset: 0x2B8
	public static string ParameterScore; //Field offset: 0x2C0
	public static string ParameterScreenClass; //Field offset: 0x2C8
	public static string ParameterScreenName; //Field offset: 0x2D0
	public static string ParameterSearchTerm; //Field offset: 0x2D8
	public static string ParameterShipping; //Field offset: 0x2E0
	public static string ParameterShippingTier; //Field offset: 0x2E8
	public static string ParameterSource; //Field offset: 0x2F0
	public static string ParameterSourcePlatform; //Field offset: 0x2F8
	public static string ParameterStartDate; //Field offset: 0x300
	public static string ParameterSuccess; //Field offset: 0x308
	public static string ParameterTax; //Field offset: 0x310
	public static string ParameterTerm; //Field offset: 0x318
	public static string ParameterTransactionID; //Field offset: 0x320
	public static string ParameterTravelClass; //Field offset: 0x328
	public static string ParameterValue; //Field offset: 0x330
	public static string ParameterVirtualCurrencyName; //Field offset: 0x338
	public static string UserPropertyAllowAdPersonalizationSignals; //Field offset: 0x340
	public static string UserPropertySignUpMethod; //Field offset: 0x348

	private static FirebaseAnalytics() { }

	public static Task<String> GetAnalyticsInstanceIdAsync() { }

	public static Task<Int64> GetSessionIdAsync() { }

	public static void InitiateOnDeviceConversionMeasurementWithEmailAddress(string emailAddress) { }

	public static void InitiateOnDeviceConversionMeasurementWithHashedEmailAddress(Byte[] hashedEmailAddress) { }

	public static void InitiateOnDeviceConversionMeasurementWithHashedPhoneNumber(Byte[] hashedPhoneNumber) { }

	public static void InitiateOnDeviceConversionMeasurementWithPhoneNumber(string phoneNumber) { }

	public static void LogEvent(string name, Parameter[] parameters) { }

	public static void LogEvent(string name) { }

	public static void LogEvent(string name, string parameterName, double parameterValue) { }

	public static void LogEvent(string name, string parameterName, string parameterValue) { }

	public static void LogEvent(string name, string parameterName, long parameterValue) { }

	public static void LogEvent(string name, string parameterName, int parameterValue) { }

	public static void ResetAnalyticsData() { }

	public static void SetAnalyticsCollectionEnabled(bool enabled) { }

	public static void SetConsent(IDictionary<ConsentType, ConsentStatus> consentSettings) { }

	public static void SetSessionTimeoutDuration(TimeSpan timeSpan) { }

	public static void SetUserId(string userId) { }

	public static void SetUserProperty(string name, string property) { }

}


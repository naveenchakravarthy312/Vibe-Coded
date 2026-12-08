//Type is in global namespace

public class MaxSdkAndroid : MaxSdkBase
{
	public class BackgroundCallbackProxy : AndroidJavaProxy
	{

		public BackgroundCallbackProxy() { }

		public void onEvent(string propsStr) { }

	}

	private static readonly AndroidJavaClass MaxUnityPluginClass; //Field offset: 0x0
	private static readonly BackgroundCallbackProxy BackgroundCallback; //Field offset: 0x8

	private static MaxSdkAndroid() { }

	public MaxSdkAndroid() { }

	[Obsolete("This API has been deprecated and will be removed in a future release. Please use CreateBanner(string adUnitIdentifier, AdViewConfiguration configuration) instead.")]
	public static void CreateBanner(string adUnitIdentifier, BannerPosition bannerPosition) { }

	[Obsolete("This API has been deprecated and will be removed in a future release. Please use CreateBanner(string adUnitIdentifier, AdViewConfiguration configuration) instead.")]
	public static void CreateBanner(string adUnitIdentifier, float x, float y) { }

	public static void CreateBanner(string adUnitIdentifier, AdViewConfiguration configuration) { }

	public static void CreateMRec(string adUnitIdentifier, AdViewConfiguration configuration) { }

	[Obsolete("This API has been deprecated and will be removed in a future release. Please use CreateMRec(string adUnitIdentifier, AdViewConfiguration configuration) instead.")]
	public static void CreateMRec(string adUnitIdentifier, AdViewPosition mrecPosition) { }

	[Obsolete("This API has been deprecated and will be removed in a future release. Please use CreateMRec(string adUnitIdentifier, AdViewConfiguration configuration) instead.")]
	public static void CreateMRec(string adUnitIdentifier, float x, float y) { }

	public static void DestroyBanner(string adUnitIdentifier) { }

	public static void DestroyMRec(string adUnitIdentifier) { }

	public static string GetAdValue(string adUnitIdentifier, string key) { }

	public static List<MediatedNetworkInfo> GetAvailableMediatedNetworks() { }

	public static Rect GetBannerLayout(string adUnitIdentifier) { }

	public static Rect GetMRecLayout(string adUnitIdentifier) { }

	public static SafeAreaInsets GetSafeAreaInsets() { }

	public static SdkConfiguration GetSdkConfiguration() { }

	public static bool HasUserConsent() { }

	public static void HideBanner(string adUnitIdentifier) { }

	public static void HideMRec(string adUnitIdentifier) { }

	public static void InitializeSdk(String[] adUnitIds = null) { }

	public static bool IsAppOpenAdReady(string adUnitIdentifier) { }

	public static bool IsDoNotSell() { }

	public static bool IsDoNotSellSet() { }

	public static bool IsInitialized() { }

	public static bool IsInterstitialReady(string adUnitIdentifier) { }

	public static bool IsMuted() { }

	public static bool IsRewardedAdReady(string adUnitIdentifier) { }

	public static bool IsUserConsentSet() { }

	public static bool IsVerboseLoggingEnabled() { }

	public static void LoadAppOpenAd(string adUnitIdentifier) { }

	public static void LoadBanner(string adUnitIdentifier) { }

	public static void LoadInterstitial(string adUnitIdentifier) { }

	public static void LoadMRec(string adUnitIdentifier) { }

	public static void LoadRewardedAd(string adUnitIdentifier) { }

	public static void SetAppOpenAdExtraParameter(string adUnitIdentifier, string key, string value) { }

	public static void SetAppOpenAdLocalExtraParameter(string adUnitIdentifier, string key, object value) { }

	public static void SetBannerBackgroundColor(string adUnitIdentifier, Color color) { }

	public static void SetBannerCustomData(string adUnitIdentifier, string customData) { }

	public static void SetBannerExtraParameter(string adUnitIdentifier, string key, string value) { }

	public static void SetBannerLocalExtraParameter(string adUnitIdentifier, string key, object value) { }

	public static void SetBannerPlacement(string adUnitIdentifier, string placement) { }

	public static void SetBannerWidth(string adUnitIdentifier, float width) { }

	public static void SetCreativeDebuggerEnabled(bool enabled) { }

	public static void SetDoNotSell(bool doNotSell) { }

	public static void SetExceptionHandlerEnabled(bool enabled) { }

	public static void SetExtraParameter(string key, string value) { }

	public static void SetHasUserConsent(bool hasUserConsent) { }

	public static void SetInterstitialExtraParameter(string adUnitIdentifier, string key, string value) { }

	public static void SetInterstitialLocalExtraParameter(string adUnitIdentifier, string key, object value) { }

	public static void SetMRecCustomData(string adUnitIdentifier, string customData) { }

	public static void SetMRecExtraParameter(string adUnitIdentifier, string key, string value) { }

	public static void SetMRecLocalExtraParameter(string adUnitIdentifier, string key, object value) { }

	public static void SetMRecPlacement(string adUnitIdentifier, string placement) { }

	public static void SetMuted(bool muted) { }

	public static void SetRewardedAdExtraParameter(string adUnitIdentifier, string key, string value) { }

	public static void SetRewardedAdLocalExtraParameter(string adUnitIdentifier, string key, object value) { }

	[Obsolete("This API has been deprecated and will be removed in a future release. Please set your SDK key in the AppLovin Integration Manager.")]
	public static void SetSdkKey(string sdkKey) { }

	public static void SetSegmentCollection(MaxSegmentCollection segmentCollection) { }

	public static void SetTestDeviceAdvertisingIdentifiers(String[] advertisingIdentifiers) { }

	public static void SetUserData(MaxUserData userData) { }

	public static void SetUserId(string userId) { }

	public static void SetVerboseLogging(bool enabled) { }

	public static void ShowAppOpenAd(string adUnitIdentifier, string placement = null, string customData = null) { }

	public static void ShowBanner(string adUnitIdentifier) { }

	public static void ShowCreativeDebugger() { }

	public static void ShowInterstitial(string adUnitIdentifier, string placement = null, string customData = null) { }

	public static void ShowMediationDebugger() { }

	public static void ShowMRec(string adUnitIdentifier) { }

	public static void ShowRewardedAd(string adUnitIdentifier, string placement = null, string customData = null) { }

	public static void StartBannerAutoRefresh(string adUnitIdentifier) { }

	public static void StartMRecAutoRefresh(string adUnitIdentifier) { }

	public static void StopBannerAutoRefresh(string adUnitIdentifier) { }

	public static void StopMRecAutoRefresh(string adUnitIdentifier) { }

	public static void TrackEvent(string name, IDictionary<String, String> parameters = null) { }

	public static void UpdateBannerPosition(string adUnitIdentifier, float x, float y) { }

	public static void UpdateBannerPosition(string adUnitIdentifier, AdViewPosition bannerPosition) { }

	[Obsolete("This API has been deprecated and will be removed in a future release. Please use UpdateBannerPosition(string adUnitIdentifier, AdViewPosition bannerPosition) instead.")]
	public static void UpdateBannerPosition(string adUnitIdentifier, BannerPosition bannerPosition) { }

	public static void UpdateMRecPosition(string adUnitIdentifier, AdViewPosition mrecPosition) { }

	public static void UpdateMRecPosition(string adUnitIdentifier, float x, float y) { }

}


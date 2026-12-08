//Type is in global namespace

public class IAPIOSManager : MonoBehaviour, IStoreListener
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action<Boolean, String> <>9__31_0; //Field offset: 0x8
		public static Action<Boolean, String> <>9__31_1; //Field offset: 0x10

		private static <>c() { }

		public <>c() { }

		internal void <ProcessPurchase>b__31_0(bool state, string message) { }

		internal void <ProcessPurchase>b__31_1(bool state, string message) { }

	}

	[CompilerGenerated]
	private static IAPIOSManager <Instance>k__BackingField; //Field offset: 0x0
	public static string PRODUCT_MEMBER_SHIP; //Field offset: 0x8
	public static string PRODUCT_LIMITED_OFFER; //Field offset: 0x10
	public static string PRODUCT_30_DIAMOND; //Field offset: 0x18
	public static string PRODUCT_180_DIAMOND; //Field offset: 0x20
	public static string PRODUCT_420_DIAMOND; //Field offset: 0x28
	public static string PRODUCT_960_DIAMOND; //Field offset: 0x30
	public static string PRODUCT_2550_DIAMOND; //Field offset: 0x38
	public static string PRODUCT_5700_DIAMOND; //Field offset: 0x40
	public static string PRODUCT_SPECIAL_ONE_TIME_OFFER_01; //Field offset: 0x48
	public static string PRODUCT_SPECIAL_ONE_TIME_OFFER_02; //Field offset: 0x50
	public static string PRODUCT_SPECIAL_ONE_TIME_OFFER_03; //Field offset: 0x58
	private static string kProductNameAppStoreSubscription; //Field offset: 0x60
	public List<String> OFFER_LIST; //Field offset: 0x20
	public string OFFER; //Field offset: 0x28
	private Dictionary<String, Product> unConsumeProducts; //Field offset: 0x30
	private float unconsumeTimer; //Field offset: 0x38
	private IStoreController m_Controller; //Field offset: 0x40
	private IExtensionProvider m_IExtensionProvider; //Field offset: 0x48
	private IAppleExtensions m_AppleExtensions; //Field offset: 0x50
	private bool m_IsCloudMoolahStoreSelected; //Field offset: 0x58
	private bool m_PurchaseInProgress; //Field offset: 0x59
	private CrossPlatformValidator validator; //Field offset: 0x60
	private string appIdentifier; //Field offset: 0x68

	public static IAPIOSManager Instance
	{
		[CompilerGenerated]
		 get { } //Length: 88
		[CompilerGenerated]
		 set { } //Length: 104
	}

	private static IAPIOSManager() { }

	public IAPIOSManager() { }

	[CompilerGenerated]
	private void <Awake>b__27_0(Dictionary<String, Int32> _callBack) { }

	public void Awake() { }

	public void Buy180Diamond() { }

	public void Buy2550Diamond() { }

	public void Buy30Diamond() { }

	public void Buy420Diamond() { }

	public void Buy5700Diamond() { }

	public void Buy960Diamond() { }

	public void BuyLimitedOffer() { }

	public void BuyMemberShip() { }

	private void BuyProductID(string productId) { }

	private bool CheckIfProductIsAvailableForSubscriptionManager(string receipt) { }

	private void ClearProductUIs() { }

	[CompilerGenerated]
	public static IAPIOSManager get_Instance() { }

	public Dictionary<String, Product> GetUnConsumeProductsList() { }

	private bool IsInitialized() { }

	private void LoadCurrentOfferSku() { }

	private void LogProductDefinitions() { }

	private bool NeedRestoreButton() { }

	private void OnDeferred(Product item) { }

	public override void OnInitialized(IStoreController controller, IExtensionProvider extensions) { }

	public override void OnInitializeFailed(InitializationFailureReason error) { }

	public override void OnInitializeFailed(InitializationFailureReason error, string message) { }

	public override void OnPurchaseFailed(Product item, PurchaseFailureReason r) { }

	private void OnTransactionsRestored(bool success) { }

	private void PrintUnconsumedProducts() { }

	public override PurchaseProcessingResult ProcessPurchase(PurchaseEventArgs e) { }

	public void PurchaseButtonClick(string productID) { }

	public void PurchaseItem(string sku) { }

	public void RestorePurchases() { }

	[CompilerGenerated]
	public static void set_Instance(IAPIOSManager value) { }

	public void SetOfferSku(string sku) { }

	public void SpecialOffer() { }

	private void Update() { }

	private void UpdateProductPendingUI(Product p, int secondsRemaining) { }

	private void UpdateProductUI(Product p) { }

	public float UserRemainedMembership(out float expireTime) { }

}


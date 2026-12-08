//Type is in global namespace

public class IAPManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Func<Product, Boolean> <>9__33_0; //Field offset: 0x8
		public static Func<IPurchasedProductInfo, Boolean> <>9__33_1; //Field offset: 0x10
		public static Func<Product, Boolean> <>9__53_0; //Field offset: 0x18
		public static Action<Boolean, String> <>9__61_0; //Field offset: 0x20
		public static Func<IPurchasedProductInfo, Boolean> <>9__62_0; //Field offset: 0x28

		private static <>c() { }

		public <>c() { }

		internal bool <GetSubscriptionInfo>b__33_0(Product p) { }

		internal bool <GetSubscriptionInfo>b__33_1(IPurchasedProductInfo p) { }

		internal bool <OnProductsFetched>b__53_0(Product p) { }

		internal void <ProcessConsumablePurchase>b__61_0(bool state, string message) { }

		internal bool <ProcessSubscriptionPurchase>b__62_0(IPurchasedProductInfo p) { }

	}

	[CompilerGenerated]
	private struct <InitializeIAP>d__37 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
		public IAPManager <>4__this; //Field offset: 0x28
		private TaskAwaiter <>u__1; //Field offset: 0x30

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private static IAPManager <Instance>k__BackingField; //Field offset: 0x0
	private static Product my_product; //Field offset: 0x8
	public static string PRODUCT_MEMBER_SHIP; //Field offset: 0x10
	public static string PRODUCT_LIMITED_OFFER; //Field offset: 0x18
	public static string PRODUCT_SPECIAL_OFFER; //Field offset: 0x20
	public static string PRODUCT_ONETIME_OFFER; //Field offset: 0x28
	public static string PRODUCT_SHOWROOM1; //Field offset: 0x30
	public static string PRODUCT_SHOWROOM2; //Field offset: 0x38
	public static string PRODUCT_SHOWROOM3; //Field offset: 0x40
	public static string PRODUCT_SHOWROOM4; //Field offset: 0x48
	public static string PRODUCT_30_DIAMOND; //Field offset: 0x50
	public static string PRODUCT_180_DIAMOND; //Field offset: 0x58
	public static string PRODUCT_420_DIAMOND; //Field offset: 0x60
	public static string PRODUCT_960_DIAMOND; //Field offset: 0x68
	public static string PRODUCT_2550_DIAMOND; //Field offset: 0x70
	public static string PRODUCT_5700_DIAMOND; //Field offset: 0x78
	public static string PRODUCT_SPECIAL_ONE_TIME_OFFER_01; //Field offset: 0x80
	public static string PRODUCT_SPECIAL_ONE_TIME_OFFER_02; //Field offset: 0x88
	public static string PRODUCT_SPECIAL_ONE_TIME_OFFER_03; //Field offset: 0x90
	private StoreController m_StoreController; //Field offset: 0x20
	private List<Product> _products; //Field offset: 0x28
	private bool m_IsInitializing; //Field offset: 0x30
	private bool _storeConnected; //Field offset: 0x31
	private bool _productsFetched; //Field offset: 0x32
	private Order memberShipOrder; //Field offset: 0x38
	public bool IsMember; //Field offset: 0x40
	public List<String> OFFER_LIST; //Field offset: 0x48
	public string OFFER; //Field offset: 0x50

	public static IAPManager Instance
	{
		[CompilerGenerated]
		 get { } //Length: 88
		[CompilerGenerated]
		 set { } //Length: 104
	}

	private static IAPManager() { }

	public IAPManager() { }

	private void Awake() { }

	public void Buy180Diamond() { }

	public void Buy2550Diamond() { }

	public void Buy30Diamond() { }

	public void Buy420Diamond() { }

	public void Buy5700Diamond() { }

	public void Buy960Diamond() { }

	public void BuyLimitedOffer() { }

	public void BuyMemberShip() { }

	public void BuyNewOneTimeOffer(int itemIdx) { }

	private void BuyProductID(string productId) { }

	public bool CompletePurchase(Order order, Product product) { }

	[CompilerGenerated]
	public static IAPManager get_Instance() { }

	private Product GetFirstProductInOrder(Order order) { }

	public SubscriptionInfo GetSubscriptionInfo() { }

	private void HandlePendingPurchase(PendingOrder pendingOrder) { }

	[AsyncStateMachine(typeof(<InitializeIAP>d__37))]
	public void InitializeIAP() { }

	private bool IsInitialized() { }

	private void LoadCurrentOfferSku() { }

	private void OnCheckEntitlement(Entitlement entitlement) { }

	private void OnProductsFetched(List<Product> products) { }

	private void OnPurchaseComplete(ConfirmedOrder order) { }

	private void OnPurchaseConfirmed(Order order) { }

	private void OnPurchaseFailed(FailedOrder order) { }

	private void OnPurchasePending(PendingOrder pendingOrder) { }

	private void OnPurchasesFetched(Orders orders) { }

	public void OnStoreConnected() { }

	public void OnStoreDisconnected(StoreConnectionFailureDescription description) { }

	private void ParseGooglePlayReceipt(string receipt, out string purchaseData, out string dataSignature) { }

	private void ProcessConsumablePurchase(Order order, Product product) { }

	private void ProcessSubscriptionPurchase(Order order, Product product) { }

	public void PurchaseItem(string sku) { }

	[CompilerGenerated]
	public static void set_Instance(IAPManager value) { }

	public void SetOfferSku(string sku) { }

	public void SpecialOffer() { }

	private void Start() { }

}


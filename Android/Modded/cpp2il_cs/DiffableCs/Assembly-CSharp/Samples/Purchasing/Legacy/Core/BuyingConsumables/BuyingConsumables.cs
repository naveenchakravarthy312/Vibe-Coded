namespace Samples.Purchasing.Legacy.Core.BuyingConsumables;

public class BuyingConsumables : MonoBehaviour
{
	[CompilerGenerated]
	private struct <InitializeIAP>d__9 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
		public BuyingConsumables <>4__this; //Field offset: 0x28
		private TaskAwaiter <>u__1; //Field offset: 0x30

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	private StoreController m_StoreController; //Field offset: 0x20
	public string goldProductId; //Field offset: 0x28
	public string diamondProductId; //Field offset: 0x30
	public Text GoldCountText; //Field offset: 0x38
	public Text DiamondCountText; //Field offset: 0x40
	private int m_GoldCount; //Field offset: 0x48
	private int m_DiamondCount; //Field offset: 0x4C

	public BuyingConsumables() { }

	private void AddDiamond() { }

	private void AddGold() { }

	private void Awake() { }

	public void BuyDiamond() { }

	public void BuyGold() { }

	private void FetchProducts() { }

	private Product GetFirstProductInOrder(Order order) { }

	[AsyncStateMachine(typeof(<InitializeIAP>d__9))]
	private void InitializeIAP() { }

	private void OnProductsFetched(List<Product> products) { }

	private void OnProductsFetchedFailed(ProductFetchFailed failure) { }

	private void OnPurchaseConfirmationFailed(FailedOrder order) { }

	private void OnPurchaseConfirmed(Order order) { }

	private void OnPurchaseConfirmed(ConfirmedOrder order) { }

	private void OnPurchaseFailed(FailedOrder order) { }

	private void OnPurchasePending(PendingOrder order) { }

	private void OnStoreConnected() { }

	private void OnStoreDisconnected(StoreConnectionFailureDescription description) { }

	private void Start() { }

	private void UpdateUI() { }

}


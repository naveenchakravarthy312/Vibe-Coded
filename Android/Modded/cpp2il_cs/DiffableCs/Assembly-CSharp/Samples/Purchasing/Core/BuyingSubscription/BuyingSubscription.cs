namespace Samples.Purchasing.Core.BuyingSubscription;

public class BuyingSubscription : MonoBehaviour
{
	[CompilerGenerated]
	private struct <InitializeIAP>d__5 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
		public BuyingSubscription <>4__this; //Field offset: 0x28
		private TaskAwaiter <>u__1; //Field offset: 0x30

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	private StoreController m_StoreController; //Field offset: 0x20
	public string subscriptionProductId; //Field offset: 0x28
	public Text isSubscribedText; //Field offset: 0x30
	public bool isSubscribed; //Field offset: 0x38

	public BuyingSubscription() { }

	[CompilerGenerated]
	private bool <CheckSubscription>b__9_0(Product p) { }

	private void Awake() { }

	public void BuySubscription() { }

	private void CheckSubscription() { }

	private void FetchProducts() { }

	[AsyncStateMachine(typeof(<InitializeIAP>d__5))]
	private void InitializeIAP() { }

	private void OnCheckEntitlement(Entitlement entitlement) { }

	private void OnProductsFetched(List<Product> products) { }

	private void OnProductsFetchFailed(ProductFetchFailed productFetchFailed) { }

	private void OnPurchaseConfirmed(Order order) { }

	private void OnPurchasePending(PendingOrder order) { }

	private void OnStoreConnected() { }

	private void OnStoreDisconnected(StoreConnectionFailureDescription storeConnectionFailureDescription) { }

	private void UpdateUI() { }

}


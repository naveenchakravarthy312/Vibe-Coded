namespace UnityEngine.Purchasing;

[Nullable(0)]
[NullableContext(1)]
internal class GoogleQueryPurchasesUseCase : IGoogleQueryPurchasesUseCase
{
	[CompilerGenerated]
	private sealed class <>c
	{
		[Nullable(0)]
		public static readonly <>c <>9; //Field offset: 0x0
		[Nullable(0)]
		public static Func<IEnumerable`1<IGooglePurchase>, IEnumerable`1<IGooglePurchase>> <>9__5_0; //Field offset: 0x8

		private static <>c() { }

		public <>c() { }

		[NullableContext(0)]
		internal IEnumerable<IGooglePurchase> <QueryPurchases>b__5_0(IEnumerable<IGooglePurchase> result) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass10_0
	{
		[Nullable(0)]
		public string purchaseToken; //Field offset: 0x10

		public <>c__DisplayClass10_0() { }

		[NullableContext(0)]
		internal bool <GetPurchaseByToken>b__0(IGooglePurchase purchase) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass7_0
	{
		[Nullable(new IL2CPP_TYPE_U1[] {0, 2, 1})]
		public TaskCompletionSource<List`1<AndroidJavaObject>> taskCompletion; //Field offset: 0x10

		public <>c__DisplayClass7_0() { }

		[NullableContext(0)]
		internal void <GetRawPurchasesFromBillingClient>b__0(IGoogleBillingResult billingResult, IEnumerable<AndroidJavaObject> purchases) { }

	}

	[CompilerGenerated]
	private struct <GetPurchaseByToken>d__10 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		[Nullable(0)]
		public AsyncTaskMethodBuilder<IGooglePurchase> <>t__builder; //Field offset: 0x8
		[Nullable(0)]
		public string purchaseToken; //Field offset: 0x20
		[Nullable(0)]
		public GoogleQueryPurchasesUseCase <>4__this; //Field offset: 0x28
		[Nullable(0)]
		private <>c__DisplayClass10_0 <>8__1; //Field offset: 0x30
		[Nullable(new IL2CPP_TYPE_U1[] {0, 1, 1})]
		private TaskAwaiter<List`1<IGooglePurchase>> <>u__1; //Field offset: 0x38

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private struct <PreFetchMissingProductDetails>d__8 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncTaskMethodBuilder <>t__builder; //Field offset: 0x8
		[Nullable(new IL2CPP_TYPE_U1[] {0, 1})]
		public IEnumerable<AndroidJavaObject> purchases; //Field offset: 0x20
		[Nullable(0)]
		public GoogleQueryPurchasesUseCase <>4__this; //Field offset: 0x28
		private TaskAwaiter <>u__1; //Field offset: 0x30

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private struct <QueryPurchases>d__5 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		[Nullable(new IL2CPP_TYPE_U1[] {0, 0, 1})]
		public AsyncTaskMethodBuilder<List`1<IGooglePurchase>> <>t__builder; //Field offset: 0x8
		[Nullable(0)]
		public GoogleQueryPurchasesUseCase <>4__this; //Field offset: 0x20
		[Nullable(0)]
		private TaskAwaiter<IEnumerable`1<IGooglePurchase>[]> <>u__1; //Field offset: 0x28

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private struct <QueryPurchasesWithSkuType>d__6 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		[Nullable(new IL2CPP_TYPE_U1[] {0, 0, 1})]
		public AsyncTaskMethodBuilder<IEnumerable`1<IGooglePurchase>> <>t__builder; //Field offset: 0x8
		[Nullable(0)]
		public GoogleQueryPurchasesUseCase <>4__this; //Field offset: 0x20
		[Nullable(0)]
		public string skuType; //Field offset: 0x28
		[Nullable(new IL2CPP_TYPE_U1[] {0, 1})]
		private List<AndroidJavaObject> <purchaseList>5__2; //Field offset: 0x30
		[Nullable(new IL2CPP_TYPE_U1[] {0, 2, 1})]
		private TaskAwaiter<List`1<AndroidJavaObject>> <>u__1; //Field offset: 0x38
		private TaskAwaiter <>u__2; //Field offset: 0x40

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	private readonly IBillingClient m_BillingClient; //Field offset: 0x10
	private readonly IGooglePurchaseBuilder m_PurchaseBuilder; //Field offset: 0x18
	private readonly IQueryProductDetailsService m_QueryProductDetailsService; //Field offset: 0x20
	private readonly IGoogleCachedQueryProductDetailsService m_CachedQueryProductDetailsService; //Field offset: 0x28

	[Preserve]
	internal GoogleQueryPurchasesUseCase(IBillingClient billingClient, IGooglePurchaseBuilder purchaseBuilder, IQueryProductDetailsService queryProductDetailsService, IGoogleCachedQueryProductDetailsService cachedQueryProductDetailsService) { }

	[CompilerGenerated]
	[NullableContext(0)]
	private bool <PreFetchMissingProductDetails>b__8_0(string sku) { }

	[AsyncStateMachine(typeof(<GetPurchaseByToken>d__10))]
	[NullableContext(2)]
	public override Task<IGooglePurchase> GetPurchaseByToken(string purchaseToken) { }

	private Task<List`1<AndroidJavaObject>> GetRawPurchasesFromBillingClient(string skuType) { }

	private static IEnumerable<String> GetSkusFromPurchase(AndroidJavaObject purchase) { }

	private static bool IsResultOk(IGoogleBillingResult result) { }

	[AsyncStateMachine(typeof(<PreFetchMissingProductDetails>d__8))]
	private Task PreFetchMissingProductDetails(IEnumerable<AndroidJavaObject> purchases) { }

	[AsyncStateMachine(typeof(<QueryPurchases>d__5))]
	public override Task<List`1<IGooglePurchase>> QueryPurchases() { }

	[AsyncStateMachine(typeof(<QueryPurchasesWithSkuType>d__6))]
	private Task<IEnumerable`1<IGooglePurchase>> QueryPurchasesWithSkuType(string skuType) { }

}


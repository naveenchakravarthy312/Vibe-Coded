namespace UnityEngine.Purchasing;

[Nullable(0)]
[NullableContext(1)]
internal class QueryProductDetailsService : IQueryProductDetailsService
{
	[CompilerGenerated]
	private sealed class <>c
	{
		[Nullable(0)]
		public static readonly <>c <>9; //Field offset: 0x0
		[Nullable(0)]
		public static Func<Boolean, Boolean> <>9__10_0; //Field offset: 0x8
		[Nullable(0)]
		public static Func<ProductDefinition, Boolean> <>9__12_0; //Field offset: 0x10
		[Nullable(0)]
		public static Func<ProductDefinition, String> <>9__12_1; //Field offset: 0x18
		[Nullable(0)]
		public static Func<ProductDefinition, Boolean> <>9__13_0; //Field offset: 0x20
		[Nullable(0)]
		public static Func<ProductDefinition, String> <>9__13_1; //Field offset: 0x28

		private static <>c() { }

		public <>c() { }

		internal bool <AreAllProductDetailsCached>b__10_0(bool isCached) { }

		[NullableContext(0)]
		internal bool <QueryInAppsAsync>b__12_0(ProductDefinition product) { }

		[NullableContext(0)]
		internal string <QueryInAppsAsync>b__12_1(ProductDefinition product) { }

		[NullableContext(0)]
		internal bool <QuerySubsAsync>b__13_0(ProductDefinition product) { }

		[NullableContext(0)]
		internal string <QuerySubsAsync>b__13_1(ProductDefinition product) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass14_0
	{
		[Nullable(new IL2CPP_TYPE_U1[] {0, 0, 1, 1, 1})]
		public TaskCompletionSource<ValueTuple`2<IGoogleBillingResult, IEnumerable`1<AndroidJavaObject>>> taskCompletionSource; //Field offset: 0x10

		public <>c__DisplayClass14_0() { }

		[NullableContext(0)]
		internal void <QueryProductDetails>b__0(IGoogleBillingResult billingResult, List<AndroidJavaObject> productDetails) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass7_0
	{
		private struct <<QueryProductDetailsByRawSkus>g__QueryAndCache|0>d : IAsyncStateMachine
		{
			public int <>1__state; //Field offset: 0x0
			public AsyncTaskMethodBuilder <>t__builder; //Field offset: 0x8
			[Nullable(0)]
			public <>c__DisplayClass7_0 <>4__this; //Field offset: 0x20
			[Nullable(0)]
			public string productType; //Field offset: 0x28
			[Nullable(new IL2CPP_TYPE_U1[] {0, 0, 1, 1, 1})]
			private TaskAwaiter<ValueTuple`2<IGoogleBillingResult, IEnumerable`1<AndroidJavaObject>>> <>u__1; //Field offset: 0x30

			private override void MoveNext() { }

			[DebuggerHidden]
			private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

		}

		[Nullable(0)]
		public QueryProductDetailsService <>4__this; //Field offset: 0x10
		[Nullable(0)]
		public List<String> skuList; //Field offset: 0x18

		public <>c__DisplayClass7_0() { }

		[AsyncStateMachine(typeof(<<QueryProductDetailsByRawSkus>g__QueryAndCache|0>d))]
		internal Task <QueryProductDetailsByRawSkus>g__QueryAndCache|0(string productType) { }

	}

	[CompilerGenerated]
	private struct <QueryInAppsAndSubsProductDetails>d__8 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		[Nullable(0)]
		public AsyncTaskMethodBuilder<ProductDetailsQueryResponse> <>t__builder; //Field offset: 0x8
		[Nullable(0)]
		public QueryProductDetailsService <>4__this; //Field offset: 0x20
		[Nullable(new IL2CPP_TYPE_U1[] {0, 1})]
		public IReadOnlyCollection<ProductDefinition> products; //Field offset: 0x28
		[Nullable(new IL2CPP_TYPE_U1[] {0, 1, 0, 1, 1, 1})]
		private List<Task`1<ValueTuple`2<IGoogleBillingResult, IEnumerable`1<AndroidJavaObject>>>> <tasks>5__2; //Field offset: 0x30
		[Nullable(0)]
		private TaskAwaiter<ValueTuple`2<IGoogleBillingResult, IEnumerable`1<AndroidJavaObject>>[]> <>u__1; //Field offset: 0x38

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private struct <QueryProductDescriptions>d__5 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		[Nullable(new IL2CPP_TYPE_U1[] {0, 0, 1})]
		public AsyncTaskMethodBuilder<List`1<ProductDescription>> <>t__builder; //Field offset: 0x8
		[Nullable(0)]
		public QueryProductDetailsService <>4__this; //Field offset: 0x20
		[Nullable(new IL2CPP_TYPE_U1[] {0, 1})]
		public IReadOnlyCollection<ProductDefinition> products; //Field offset: 0x28
		[Nullable(new IL2CPP_TYPE_U1[] {0, 1, 1})]
		private TaskAwaiter<List`1<AndroidJavaObject>> <>u__1; //Field offset: 0x30

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private struct <QueryProductDetails>d__6 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		[Nullable(new IL2CPP_TYPE_U1[] {0, 0, 1})]
		public AsyncTaskMethodBuilder<List`1<AndroidJavaObject>> <>t__builder; //Field offset: 0x8
		[Nullable(0)]
		public QueryProductDetailsService <>4__this; //Field offset: 0x20
		[Nullable(new IL2CPP_TYPE_U1[] {0, 1})]
		public IReadOnlyCollection<ProductDefinition> products; //Field offset: 0x28
		[Nullable(new IL2CPP_TYPE_U1[] {0, 1})]
		private TaskAwaiter<ProductDetailsQueryResponse> <>u__1; //Field offset: 0x30

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private struct <QueryProductDetailsByRawSkus>d__7 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncTaskMethodBuilder <>t__builder; //Field offset: 0x8
		[Nullable(0)]
		public QueryProductDetailsService <>4__this; //Field offset: 0x20
		[Nullable(new IL2CPP_TYPE_U1[] {0, 1})]
		public IEnumerable<String> skus; //Field offset: 0x28
		private TaskAwaiter <>u__1; //Field offset: 0x30

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	private readonly IBillingClient m_BillingClient; //Field offset: 0x10
	private readonly IGoogleCachedQueryProductDetailsService m_GoogleCachedQueryProductDetailsService; //Field offset: 0x18
	private readonly IProductDetailsConverter m_ProductDetailsConverter; //Field offset: 0x20

	[Preserve]
	internal QueryProductDetailsService(IBillingClient billingClient, IGoogleCachedQueryProductDetailsService googleCachedQueryProductDetailsService, IProductDetailsConverter productDetailsConverter) { }

	private bool AreAllProductDetailsCached(IEnumerable<ProductDefinition> products) { }

	private IEnumerable<AndroidJavaObject> GetCachedProductDetails(IEnumerable<ProductDefinition> products) { }

	[AsyncStateMachine(typeof(<QueryInAppsAndSubsProductDetails>d__8))]
	private Task<ProductDetailsQueryResponse> QueryInAppsAndSubsProductDetails(IReadOnlyCollection<ProductDefinition> products) { }

	private Task<ValueTuple`2<IGoogleBillingResult, IEnumerable`1<AndroidJavaObject>>> QueryInAppsAsync(IEnumerable<ProductDefinition> products) { }

	[AsyncStateMachine(typeof(<QueryProductDescriptions>d__5))]
	public override Task<List`1<ProductDescription>> QueryProductDescriptions(IReadOnlyCollection<ProductDefinition> products) { }

	public override Task<List`1<AndroidJavaObject>> QueryProductDetails(ProductDefinition product) { }

	[AsyncStateMachine(typeof(<QueryProductDetails>d__6))]
	public override Task<List`1<AndroidJavaObject>> QueryProductDetails(IReadOnlyCollection<ProductDefinition> products) { }

	private Task<ValueTuple`2<IGoogleBillingResult, IEnumerable`1<AndroidJavaObject>>> QueryProductDetails(List<String> productList, string type) { }

	[AsyncStateMachine(typeof(<QueryProductDetailsByRawSkus>d__7))]
	public override Task QueryProductDetailsByRawSkus(IEnumerable<String> skus) { }

	private Task<ValueTuple`2<IGoogleBillingResult, IEnumerable`1<AndroidJavaObject>>> QuerySubsAsync(IEnumerable<ProductDefinition> products) { }

	private bool ShouldRetryQuery(IEnumerable<ProductDefinition> requestedProducts, IProductDetailsQueryResponse queryResponse) { }

}


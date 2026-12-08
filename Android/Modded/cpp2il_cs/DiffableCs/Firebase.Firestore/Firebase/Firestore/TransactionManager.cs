namespace Firebase.Firestore;

internal sealed class TransactionManager : IDisposable
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass6_0
	{
		public bool callbackWrapperInvoked; //Field offset: 0x0
		public Task<T> lastCallbackTask; //Field offset: 0x0
		public Exception lastCallbackException; //Field offset: 0x0
		public TransactionManager <>4__this; //Field offset: 0x0
		public Func<Transaction, Task`1<T>> callback; //Field offset: 0x0
		public int callbackId; //Field offset: 0x0

		public <>c__DisplayClass6_0`1() { }

		internal Task <RunTransactionAsync>b__0(TransactionCallbackProxy callbackProxy) { }

		internal T <RunTransactionAsync>b__1(Task overallTask) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass6_1
	{
		public Transaction transaction; //Field offset: 0x0
		public <>c__DisplayClass6_0<T> CS$<>8__locals1; //Field offset: 0x0

		public <>c__DisplayClass6_1`1() { }

		internal Task<T> <RunTransactionAsync>b__2() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass8_0
	{
		public TransactionCallbackProxy callbackProxy; //Field offset: 0x10

		public <>c__DisplayClass8_0() { }

		internal void <ExecuteCallback>b__0(Task task) { }

	}

	public sealed class TransactionCallbackDelegate : MulticastDelegate
	{

		public TransactionCallbackDelegate(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(IntPtr transactionCallbackProxyPtr, AsyncCallback callback, object object) { }

		public override bool EndInvoke(IAsyncResult result) { }

		public override bool Invoke(IntPtr transactionCallbackProxyPtr) { }

	}

	private static readonly ListenerRegistrationMap<Func`2<TransactionCallbackProxy, Task>> _callbacks; //Field offset: 0x0
	private readonly FirebaseFirestore _firestore; //Field offset: 0x10
	private readonly TransactionManagerProxy _transactionManagerProxy; //Field offset: 0x18

	private static TransactionManager() { }

	internal TransactionManager(FirebaseFirestore firestore, FirestoreProxy firestoreProxy) { }

	public override void Dispose() { }

	[MonoPInvokeCallback(typeof(TransactionCallbackDelegate))]
	private static bool ExecuteCallback(IntPtr transactionCallbackProxyPtr) { }

	protected virtual void Finalize() { }

	internal Task<T> RunTransactionAsync(TransactionOptions options, Func<Transaction, Task`1<T>> callback) { }

}


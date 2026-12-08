namespace Firebase.Firestore;

internal class Future_AggregateQuerySnapshot : FutureBase
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass5_0
	{
		public Future_AggregateQuerySnapshot fu; //Field offset: 0x10
		public TaskCompletionSource<AggregateQuerySnapshotProxy> tcs; //Field offset: 0x18

		public <>c__DisplayClass5_0() { }

		internal void <GetTask>b__0() { }

	}

	internal sealed class Action : MulticastDelegate
	{

		public Action(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke() { }

	}

	public sealed class SWIG_CompletionDelegate : MulticastDelegate
	{

		public SWIG_CompletionDelegate(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(int index, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(int index) { }

	}

	private static Dictionary<Int32, Action> Callbacks; //Field offset: 0x0
	private static int CallbackIndex; //Field offset: 0x8
	private static object CallbackLock; //Field offset: 0x10
	private HandleRef swigCPtr; //Field offset: 0x28
	private IntPtr callbackData; //Field offset: 0x38
	private SWIG_CompletionDelegate SWIG_CompletionCB; //Field offset: 0x40

	private static Future_AggregateQuerySnapshot() { }

	internal Future_AggregateQuerySnapshot(IntPtr cPtr, bool cMemoryOwn) { }

	public Future_AggregateQuerySnapshot() { }

	public virtual void Dispose(bool disposing) { }

	internal static HandleRef getCPtr(Future_AggregateQuerySnapshot obj) { }

	public AggregateQuerySnapshotProxy GetResult() { }

	public static Task<AggregateQuerySnapshotProxy> GetTask(Future_AggregateQuerySnapshot fu) { }

	private void SetCompletionData(IntPtr data) { }

	public void SetOnCompletionCallback(Action userCompletionCallback) { }

	[MonoPInvokeCallback(typeof(SWIG_CompletionDelegate))]
	private static void SWIG_CompletionDispatcher(int key) { }

	public static void SWIG_FreeCompletionData(IntPtr data) { }

	internal IntPtr SWIG_OnCompletion(SWIG_CompletionDelegate cs_callback, int cs_key) { }

	internal static HandleRef swigRelease(Future_AggregateQuerySnapshot obj) { }

	private void ThrowIfDisposed() { }

}


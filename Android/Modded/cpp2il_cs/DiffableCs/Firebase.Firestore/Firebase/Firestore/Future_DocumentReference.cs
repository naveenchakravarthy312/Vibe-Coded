namespace Firebase.Firestore;

internal class Future_DocumentReference : FutureBase
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass5_0
	{
		public Future_DocumentReference fu; //Field offset: 0x10
		public TaskCompletionSource<DocumentReferenceProxy> tcs; //Field offset: 0x18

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

	private static Future_DocumentReference() { }

	internal Future_DocumentReference(IntPtr cPtr, bool cMemoryOwn) { }

	public Future_DocumentReference() { }

	public virtual void Dispose(bool disposing) { }

	internal static HandleRef getCPtr(Future_DocumentReference obj) { }

	public DocumentReferenceProxy GetResult() { }

	public static Task<DocumentReferenceProxy> GetTask(Future_DocumentReference fu) { }

	private void SetCompletionData(IntPtr data) { }

	public void SetOnCompletionCallback(Action userCompletionCallback) { }

	[MonoPInvokeCallback(typeof(SWIG_CompletionDelegate))]
	private static void SWIG_CompletionDispatcher(int key) { }

	public static void SWIG_FreeCompletionData(IntPtr data) { }

	internal IntPtr SWIG_OnCompletion(SWIG_CompletionDelegate cs_callback, int cs_key) { }

	internal static HandleRef swigRelease(Future_DocumentReference obj) { }

	private void ThrowIfDisposed() { }

}


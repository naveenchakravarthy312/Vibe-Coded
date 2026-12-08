namespace Firebase.Messaging;

internal sealed class FirebaseMessagingInternal
{
	public class Listener : IDisposable
	{
		[CompilerGenerated]
		private sealed class <>c__DisplayClass13_0
		{
			public IntPtr message; //Field offset: 0x10
			public bool tookOwnership; //Field offset: 0x18

			public <>c__DisplayClass13_0() { }

			internal bool <MessageReceivedDelegateMethod>b__0() { }

		}

		[CompilerGenerated]
		private sealed class <>c__DisplayClass14_0
		{
			public string token; //Field offset: 0x10

			public <>c__DisplayClass14_0() { }

			internal void <TokenReceivedDelegateMethod>b__0() { }

		}

		public sealed class MessageReceivedDelegate : MulticastDelegate
		{

			public MessageReceivedDelegate(object object, IntPtr method) { }

			public override IAsyncResult BeginInvoke(IntPtr message, AsyncCallback callback, object object) { }

			public override bool EndInvoke(IAsyncResult result) { }

			public override bool Invoke(IntPtr message) { }

		}

		public sealed class TokenReceivedDelegate : MulticastDelegate
		{

			public TokenReceivedDelegate(object object, IntPtr method) { }

			public override IAsyncResult BeginInvoke(string token, AsyncCallback callback, object object) { }

			public override void EndInvoke(IAsyncResult result) { }

			public override void Invoke(string token) { }

		}

		private static Listener listener; //Field offset: 0x0
		private MessageReceivedDelegate messageReceivedDelegate; //Field offset: 0x10
		private TokenReceivedDelegate tokenReceivedDelegate; //Field offset: 0x18
		private FirebaseApp app; //Field offset: 0x20

		internal static FirebaseApp App
		{
			internal get { } //Length: 320
		}

		private Listener() { }

		internal static Listener Create() { }

		internal static void Destroy() { }

		public override void Dispose() { }

		protected virtual void Finalize() { }

		internal static FirebaseApp get_App() { }

		[MonoPInvokeCallback(typeof(MessageReceivedDelegate))]
		private static bool MessageReceivedDelegateMethod(IntPtr message) { }

		[MonoPInvokeCallback(typeof(TokenReceivedDelegate))]
		private static void TokenReceivedDelegateMethod(string token) { }

	}

	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private static EventHandler<MessageReceivedEventArgs> MessageReceivedInternal; //Field offset: 0x0
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private static EventHandler<TokenReceivedEventArgs> TokenReceivedInternal; //Field offset: 0x8
	private static Listener listener; //Field offset: 0x10

	public static event EventHandler<MessageReceivedEventArgs> MessageReceived
	{
		 add { } //Length: 316
		 remove { } //Length: 316
	}

	internal static event EventHandler<MessageReceivedEventArgs> MessageReceivedInternal
	{
		[CompilerGenerated]
		internal add { } //Length: 240
		[CompilerGenerated]
		internal remove { } //Length: 240
	}

	public static event EventHandler<TokenReceivedEventArgs> TokenReceived
	{
		 add { } //Length: 316
		 remove { } //Length: 316
	}

	internal static event EventHandler<TokenReceivedEventArgs> TokenReceivedInternal
	{
		[CompilerGenerated]
		internal add { } //Length: 244
		[CompilerGenerated]
		internal remove { } //Length: 244
	}

	private static FirebaseApp App
	{
		private get { } //Length: 4
	}

	private static FirebaseMessagingInternal() { }

	public FirebaseMessagingInternal() { }

	public static void add_MessageReceived(EventHandler<MessageReceivedEventArgs> value) { }

	[CompilerGenerated]
	internal static void add_MessageReceivedInternal(EventHandler<MessageReceivedEventArgs> value) { }

	public static void add_TokenReceived(EventHandler<TokenReceivedEventArgs> value) { }

	[CompilerGenerated]
	internal static void add_TokenReceivedInternal(EventHandler<TokenReceivedEventArgs> value) { }

	internal static void CreateOrDestroyListener() { }

	public static Task DeleteTokenAsync() { }

	public static bool DeliveryMetricsExportToBigQueryEnabled() { }

	public static void ExportFix() { }

	private static FirebaseApp get_App() { }

	public static Task<String> GetTokenAsync() { }

	public static bool IsTokenRegistrationOnInitEnabled() { }

	public static void remove_MessageReceived(EventHandler<MessageReceivedEventArgs> value) { }

	[CompilerGenerated]
	internal static void remove_MessageReceivedInternal(EventHandler<MessageReceivedEventArgs> value) { }

	public static void remove_TokenReceived(EventHandler<TokenReceivedEventArgs> value) { }

	[CompilerGenerated]
	internal static void remove_TokenReceivedInternal(EventHandler<TokenReceivedEventArgs> value) { }

	public static Task RequestPermissionAsync() { }

	private static void SendPendingEvents() { }

	public static void SetDeliveryMetricsExportToBigQuery(bool enable) { }

	private static void SetListenerCallbacks(MessageReceivedDelegate messageCallback, TokenReceivedDelegate tokenCallback) { }

	private static void SetListenerCallbacksEnabled(bool message_callback_enabled, bool token_callback_enabled) { }

	public static void SetTokenRegistrationOnInitEnabled(bool enable) { }

	public static Task SubscribeAsync(string topic) { }

	public static Task UnsubscribeAsync(string topic) { }

}


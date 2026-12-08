namespace GooglePlayGames.Android;

public class AndroidNearbyConnectionClient : INearbyConnectionClient
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass11_0
	{
		public Nullable<TimeSpan> advertisingDuration; //Field offset: 0x10

		public <>c__DisplayClass11_0() { }

		internal void <StartAdvertising>b__0(AndroidJavaObject v) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass18_0
	{
		public Nullable<TimeSpan> advertisingDuration; //Field offset: 0x10

		public <>c__DisplayClass18_0() { }

		internal void <StartDiscovery>b__0(AndroidJavaObject v) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass31_0
	{
		public Action<T> toConvert; //Field offset: 0x0

		public <>c__DisplayClass31_0`1() { }

		internal void <ToOnGameThread>b__0(T val) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass31_1
	{
		public T val; //Field offset: 0x0
		public <>c__DisplayClass31_0<T> CS$<>8__locals1; //Field offset: 0x0

		public <>c__DisplayClass31_1`1() { }

		internal void <ToOnGameThread>b__1() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass32_0
	{
		public Action<T1, T2> toConvert; //Field offset: 0x0

		public <>c__DisplayClass32_0`2() { }

		internal void <ToOnGameThread>b__0(T1 val1, T2 val2) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass32_1
	{
		public T1 val1; //Field offset: 0x0
		public T2 val2; //Field offset: 0x0
		public <>c__DisplayClass32_0<T1, T2> CS$<>8__locals1; //Field offset: 0x0

		public <>c__DisplayClass32_1`2() { }

		internal void <ToOnGameThread>b__1() { }

	}

	private class AdvertisingConnectionLifecycleCallbackProxy : AndroidJavaProxy
	{
		private Action<AdvertisingResult> mResultCallback; //Field offset: 0x20
		private Action<ConnectionRequest> mConnectionRequestCallback; //Field offset: 0x28
		private AndroidNearbyConnectionClient mClient; //Field offset: 0x30
		private string mLocalEndpointName; //Field offset: 0x38

		public AdvertisingConnectionLifecycleCallbackProxy(Action<AdvertisingResult> resultCallback, Action<ConnectionRequest> connectionRequestCallback, AndroidNearbyConnectionClient client) { }

		public void onConnectionInitiated(string endpointId, AndroidJavaObject connectionInfo) { }

		public void onConnectionResult(string endpointId, AndroidJavaObject connectionResolution) { }

		public void onDisconnected(string endpointId) { }

	}

	private class DiscoveringConnectionLifecycleCallback : AndroidJavaProxy
	{
		private Action<ConnectionResponse> mResponseCallback; //Field offset: 0x20
		private IMessageListener mListener; //Field offset: 0x28
		private AndroidJavaObject mClient; //Field offset: 0x30

		public DiscoveringConnectionLifecycleCallback(Action<ConnectionResponse> responseCallback, IMessageListener listener, AndroidJavaObject client) { }

		public void onConnectionInitiated(string endpointId, AndroidJavaObject connectionInfo) { }

		public void onConnectionResult(string endpointId, AndroidJavaObject connectionResolution) { }

		public void onDisconnected(string endpointId) { }

	}

	private class EndpointDiscoveryCallback : AndroidJavaProxy
	{
		private IDiscoveryListener mListener; //Field offset: 0x20

		public EndpointDiscoveryCallback(IDiscoveryListener listener) { }

		private EndpointDetails CreateEndPointDetails(string endpointId, AndroidJavaObject endpointInfo) { }

		public void onEndpointFound(string endpointId, AndroidJavaObject endpointInfo) { }

		public void onEndpointLost(string endpointId) { }

	}

	private class OnGameThreadDiscoveryListener : IDiscoveryListener
	{
		[CompilerGenerated]
		private sealed class <>c__DisplayClass2_0
		{
			public OnGameThreadDiscoveryListener <>4__this; //Field offset: 0x10
			public EndpointDetails discoveredEndpoint; //Field offset: 0x18

			public <>c__DisplayClass2_0() { }

			internal void <OnEndpointFound>b__0() { }

		}

		[CompilerGenerated]
		private sealed class <>c__DisplayClass3_0
		{
			public OnGameThreadDiscoveryListener <>4__this; //Field offset: 0x10
			public string lostEndpointId; //Field offset: 0x18

			public <>c__DisplayClass3_0() { }

			internal void <OnEndpointLost>b__0() { }

		}

		private readonly IDiscoveryListener mListener; //Field offset: 0x10

		public OnGameThreadDiscoveryListener(IDiscoveryListener listener) { }

		public override void OnEndpointFound(EndpointDetails discoveredEndpoint) { }

		public override void OnEndpointLost(string lostEndpointId) { }

	}

	private class OnGameThreadMessageListener : IMessageListener
	{
		[CompilerGenerated]
		private sealed class <>c__DisplayClass2_0
		{
			public OnGameThreadMessageListener <>4__this; //Field offset: 0x10
			public string remoteEndpointId; //Field offset: 0x18
			public Byte[] data; //Field offset: 0x20
			public bool isReliableMessage; //Field offset: 0x28

			public <>c__DisplayClass2_0() { }

			internal void <OnMessageReceived>b__0() { }

		}

		[CompilerGenerated]
		private sealed class <>c__DisplayClass3_0
		{
			public OnGameThreadMessageListener <>4__this; //Field offset: 0x10
			public string remoteEndpointId; //Field offset: 0x18

			public <>c__DisplayClass3_0() { }

			internal void <OnRemoteEndpointDisconnected>b__0() { }

		}

		private readonly IMessageListener mListener; //Field offset: 0x10

		public OnGameThreadMessageListener(IMessageListener listener) { }

		public override void OnMessageReceived(string remoteEndpointId, Byte[] data, bool isReliableMessage) { }

		public override void OnRemoteEndpointDisconnected(string remoteEndpointId) { }

	}

	private class PayloadCallback : AndroidJavaProxy
	{
		private IMessageListener mListener; //Field offset: 0x20

		public PayloadCallback(IMessageListener listener) { }

		public void onPayloadReceived(string endpointId, AndroidJavaObject payload) { }

	}

	private static readonly long NearbyClientId; //Field offset: 0x0
	private static readonly int ApplicationInfoFlags; //Field offset: 0x8
	private static readonly string ServiceId; //Field offset: 0x10
	private AndroidJavaObject mClient; //Field offset: 0x10
	protected IMessageListener mAdvertisingMessageListener; //Field offset: 0x18

	private static AndroidNearbyConnectionClient() { }

	public AndroidNearbyConnectionClient() { }

	public override void AcceptConnectionRequest(string remoteEndpointId, Byte[] payload, IMessageListener listener) { }

	private AndroidJavaObject CreateAdvertisingOptions() { }

	private AndroidJavaObject CreateDiscoveryOptions() { }

	public override void DisconnectFromEndpoint(string remoteEndpointId) { }

	public override string GetAppBundleId() { }

	public override string GetServiceId() { }

	private void InternalSend(List<String> recipientEndpointIds, Byte[] payload) { }

	public override int MaxReliableMessagePayloadLength() { }

	public override int MaxUnreliableMessagePayloadLength() { }

	private static string ReadServiceId() { }

	public override void RejectConnectionRequest(string requestingEndpointId) { }

	public override void SendConnectionRequest(string name, string remoteEndpointId, Byte[] payload, Action<ConnectionResponse> responseCallback, IMessageListener listener) { }

	public override void SendReliable(List<String> recipientEndpointIds, Byte[] payload) { }

	public override void SendUnreliable(List<String> recipientEndpointIds, Byte[] payload) { }

	public override void StartAdvertising(string name, List<String> appIdentifiers, Nullable<TimeSpan> advertisingDuration, Action<AdvertisingResult> resultCallback, Action<ConnectionRequest> connectionRequestCallback) { }

	public override void StartDiscovery(string serviceId, Nullable<TimeSpan> advertisingDuration, IDiscoveryListener listener) { }

	public override void StopAdvertising() { }

	public override void StopAllConnections() { }

	public override void StopDiscovery(string serviceId) { }

	private static Action<T1, T2> ToOnGameThread(Action<T1, T2> toConvert) { }

	private static Action<T> ToOnGameThread(Action<T> toConvert) { }

}


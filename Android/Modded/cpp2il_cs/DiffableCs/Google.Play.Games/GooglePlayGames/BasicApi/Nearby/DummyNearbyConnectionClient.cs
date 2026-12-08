namespace GooglePlayGames.BasicApi.Nearby;

public class DummyNearbyConnectionClient : INearbyConnectionClient
{

	public DummyNearbyConnectionClient() { }

	public override void AcceptConnectionRequest(string remoteEndpointId, Byte[] payload, IMessageListener listener) { }

	public override void DisconnectFromEndpoint(string remoteEndpointId) { }

	public override string GetAppBundleId() { }

	public override string GetServiceId() { }

	public string LocalDeviceId() { }

	public string LocalEndpointId() { }

	public override int MaxReliableMessagePayloadLength() { }

	public override int MaxUnreliableMessagePayloadLength() { }

	public override void RejectConnectionRequest(string requestingEndpointId) { }

	public override void SendConnectionRequest(string name, string remoteEndpointId, Byte[] payload, Action<ConnectionResponse> responseCallback, IMessageListener listener) { }

	public override void SendReliable(List<String> recipientEndpointIds, Byte[] payload) { }

	public override void SendUnreliable(List<String> recipientEndpointIds, Byte[] payload) { }

	public override void StartAdvertising(string name, List<String> appIdentifiers, Nullable<TimeSpan> advertisingDuration, Action<AdvertisingResult> resultCallback, Action<ConnectionRequest> connectionRequestCallback) { }

	public override void StartDiscovery(string serviceId, Nullable<TimeSpan> advertisingTimeout, IDiscoveryListener listener) { }

	public override void StopAdvertising() { }

	public override void StopAllConnections() { }

	public override void StopDiscovery(string serviceId) { }

}


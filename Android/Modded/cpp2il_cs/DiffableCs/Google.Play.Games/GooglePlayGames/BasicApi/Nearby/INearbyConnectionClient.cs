namespace GooglePlayGames.BasicApi.Nearby;

public interface INearbyConnectionClient
{

	public void AcceptConnectionRequest(string remoteEndpointId, Byte[] payload, IMessageListener listener) { }

	public void DisconnectFromEndpoint(string remoteEndpointId) { }

	public string GetAppBundleId() { }

	public string GetServiceId() { }

	public int MaxReliableMessagePayloadLength() { }

	public int MaxUnreliableMessagePayloadLength() { }

	public void RejectConnectionRequest(string requestingEndpointId) { }

	public void SendConnectionRequest(string name, string remoteEndpointId, Byte[] payload, Action<ConnectionResponse> responseCallback, IMessageListener listener) { }

	public void SendReliable(List<String> recipientEndpointIds, Byte[] payload) { }

	public void SendUnreliable(List<String> recipientEndpointIds, Byte[] payload) { }

	public void StartAdvertising(string name, List<String> appIdentifiers, Nullable<TimeSpan> advertisingDuration, Action<AdvertisingResult> resultCallback, Action<ConnectionRequest> connectionRequestCallback) { }

	public void StartDiscovery(string serviceId, Nullable<TimeSpan> advertisingTimeout, IDiscoveryListener listener) { }

	public void StopAdvertising() { }

	public void StopAllConnections() { }

	public void StopDiscovery(string serviceId) { }

}


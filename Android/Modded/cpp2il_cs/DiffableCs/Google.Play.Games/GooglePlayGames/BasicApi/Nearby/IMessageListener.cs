namespace GooglePlayGames.BasicApi.Nearby;

public interface IMessageListener
{

	public void OnMessageReceived(string remoteEndpointId, Byte[] data, bool isReliableMessage) { }

	public void OnRemoteEndpointDisconnected(string remoteEndpointId) { }

}


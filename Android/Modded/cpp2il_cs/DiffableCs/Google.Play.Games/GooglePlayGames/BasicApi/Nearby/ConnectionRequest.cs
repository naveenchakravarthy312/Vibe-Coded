namespace GooglePlayGames.BasicApi.Nearby;

public struct ConnectionRequest
{
	private readonly EndpointDetails mRemoteEndpoint; //Field offset: 0x0
	private readonly Byte[] mPayload; //Field offset: 0x18

	public Byte[] Payload
	{
		 get { } //Length: 8
	}

	public EndpointDetails RemoteEndpoint
	{
		 get { } //Length: 20
	}

	public ConnectionRequest(string remoteEndpointId, string remoteEndpointName, string serviceId, Byte[] payload) { }

	public Byte[] get_Payload() { }

	public EndpointDetails get_RemoteEndpoint() { }

}


namespace GooglePlayGames.BasicApi.Nearby;

public struct ConnectionResponse
{
	internal enum Status
	{
		Accepted = 0,
		Rejected = 1,
		ErrorInternal = 2,
		ErrorNetworkNotConnected = 3,
		ErrorEndpointNotConnected = 4,
		ErrorAlreadyConnected = 5,
	}

	private static readonly Byte[] EmptyPayload; //Field offset: 0x0
	private readonly long mLocalClientId; //Field offset: 0x0
	private readonly string mRemoteEndpointId; //Field offset: 0x8
	private readonly Status mResponseStatus; //Field offset: 0x10
	private readonly Byte[] mPayload; //Field offset: 0x18

	public long LocalClientId
	{
		 get { } //Length: 8
	}

	public Byte[] Payload
	{
		 get { } //Length: 8
	}

	public string RemoteEndpointId
	{
		 get { } //Length: 8
	}

	public Status ResponseStatus
	{
		 get { } //Length: 8
	}

	private static ConnectionResponse() { }

	private ConnectionResponse(long localClientId, string remoteEndpointId, Status code, Byte[] payload) { }

	public static ConnectionResponse Accepted(long localClientId, string remoteEndpointId, Byte[] payload) { }

	public static ConnectionResponse AlreadyConnected(long localClientId, string remoteEndpointId) { }

	public static ConnectionResponse EndpointNotConnected(long localClientId, string remoteEndpointId) { }

	public long get_LocalClientId() { }

	public Byte[] get_Payload() { }

	public string get_RemoteEndpointId() { }

	public Status get_ResponseStatus() { }

	public static ConnectionResponse InternalError(long localClientId, string remoteEndpointId) { }

	public static ConnectionResponse NetworkNotConnected(long localClientId, string remoteEndpointId) { }

	public static ConnectionResponse Rejected(long localClientId, string remoteEndpointId) { }

}


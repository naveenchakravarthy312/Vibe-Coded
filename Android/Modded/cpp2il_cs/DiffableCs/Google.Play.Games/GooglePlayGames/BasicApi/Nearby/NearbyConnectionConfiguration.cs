namespace GooglePlayGames.BasicApi.Nearby;

public struct NearbyConnectionConfiguration
{
	public const int MaxUnreliableMessagePayloadLength = 1168; //Field offset: 0x0
	public const int MaxReliableMessagePayloadLength = 4096; //Field offset: 0x0
	private readonly Action<InitializationStatus> mInitializationCallback; //Field offset: 0x0
	private readonly long mLocalClientId; //Field offset: 0x8

	public Action<InitializationStatus> InitializationCallback
	{
		 get { } //Length: 8
	}

	public long LocalClientId
	{
		 get { } //Length: 8
	}

	public NearbyConnectionConfiguration(Action<InitializationStatus> callback, long localClientId) { }

	public Action<InitializationStatus> get_InitializationCallback() { }

	public long get_LocalClientId() { }

}


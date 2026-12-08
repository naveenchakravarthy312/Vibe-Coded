namespace GooglePlayGames.BasicApi.Nearby;

public struct AdvertisingResult
{
	private readonly ResponseStatus mStatus; //Field offset: 0x0
	private readonly string mLocalEndpointName; //Field offset: 0x8

	public string LocalEndpointName
	{
		 get { } //Length: 8
	}

	public ResponseStatus Status
	{
		 get { } //Length: 8
	}

	public bool Succeeded
	{
		 get { } //Length: 16
	}

	public AdvertisingResult(ResponseStatus status, string localEndpointName) { }

	public string get_LocalEndpointName() { }

	public ResponseStatus get_Status() { }

	public bool get_Succeeded() { }

}


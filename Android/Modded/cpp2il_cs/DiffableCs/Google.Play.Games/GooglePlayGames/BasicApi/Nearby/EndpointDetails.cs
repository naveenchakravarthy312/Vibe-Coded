namespace GooglePlayGames.BasicApi.Nearby;

public struct EndpointDetails
{
	private readonly string mEndpointId; //Field offset: 0x0
	private readonly string mName; //Field offset: 0x8
	private readonly string mServiceId; //Field offset: 0x10

	public string EndpointId
	{
		 get { } //Length: 8
	}

	public string Name
	{
		 get { } //Length: 8
	}

	public string ServiceId
	{
		 get { } //Length: 8
	}

	public EndpointDetails(string endpointId, string name, string serviceId) { }

	public string get_EndpointId() { }

	public string get_Name() { }

	public string get_ServiceId() { }

}


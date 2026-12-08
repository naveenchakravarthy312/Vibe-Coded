namespace GooglePlayGames.BasicApi.Nearby;

public interface IDiscoveryListener
{

	public void OnEndpointFound(EndpointDetails discoveredEndpoint) { }

	public void OnEndpointLost(string lostEndpointId) { }

}


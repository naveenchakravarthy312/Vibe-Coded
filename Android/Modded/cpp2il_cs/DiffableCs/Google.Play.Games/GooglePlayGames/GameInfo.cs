namespace GooglePlayGames;

public static class GameInfo
{
	private const string UnescapedApplicationId = "APP_ID"; //Field offset: 0x0
	private const string UnescapedIosClientId = "IOS_CLIENTID"; //Field offset: 0x0
	private const string UnescapedWebClientId = "WEB_CLIENTID"; //Field offset: 0x0
	private const string UnescapedNearbyServiceId = "NEARBY_SERVICE_ID"; //Field offset: 0x0
	public const string ApplicationId = "317183143925"; //Field offset: 0x0
	public const string IosClientId = "__IOS_CLIENTID__"; //Field offset: 0x0
	public const string WebClientId = "317183143925-v3c07206qr0osbnuu107r2j2p7vlmf62.apps.googleusercontent.com"; //Field offset: 0x0
	public const string NearbyConnectionServiceId = ""; //Field offset: 0x0

	public static bool ApplicationIdInitialized() { }

	public static bool IosClientIdInitialized() { }

	public static bool NearbyConnectionsInitialized() { }

	private static string ToEscapedToken(string token) { }

	public static bool WebClientIdInitialized() { }

}


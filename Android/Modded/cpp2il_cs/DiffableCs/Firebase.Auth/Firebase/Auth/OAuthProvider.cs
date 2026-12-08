namespace Firebase.Auth;

public static class OAuthProvider
{

	private static OAuthProvider() { }

	public static Credential GetCredential(string ProviderId, string idToken, string accessToken) { }

	public static Credential GetCredential(string ProviderId, string idToken, string rawNonce, string accessToken) { }

}


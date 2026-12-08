namespace Firebase.Auth;

public static class EmailAuthProvider
{

	public static string ProviderId
	{
		 get { } //Length: 196
	}

	private static EmailAuthProvider() { }

	public static string get_ProviderId() { }

	public static Credential GetCredential(string email, string password) { }

}


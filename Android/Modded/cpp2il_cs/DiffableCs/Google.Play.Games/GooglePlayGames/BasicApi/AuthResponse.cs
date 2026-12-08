namespace GooglePlayGames.BasicApi;

public class AuthResponse
{
	private readonly string _authCode; //Field offset: 0x10
	private readonly List<AuthScope> _grantedScopes; //Field offset: 0x18

	public AuthResponse(string authCode, List<AuthScope> grantedScopes) { }

	public virtual bool Equals(object obj) { }

	public string GetAuthCode() { }

	public List<AuthScope> GetGrantedScopes() { }

	public virtual int GetHashCode() { }

	public virtual string ToString() { }

}


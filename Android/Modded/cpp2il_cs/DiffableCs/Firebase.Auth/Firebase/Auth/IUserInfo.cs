namespace Firebase.Auth;

public interface IUserInfo
{

	public string DisplayName
	{
		 get { } //Length: 0
	}

	public string Email
	{
		 get { } //Length: 0
	}

	public Uri PhotoUrl
	{
		 get { } //Length: 0
	}

	public string ProviderId
	{
		 get { } //Length: 0
	}

	public string UserId
	{
		 get { } //Length: 0
	}

	public string get_DisplayName() { }

	public string get_Email() { }

	public Uri get_PhotoUrl() { }

	public string get_ProviderId() { }

	public string get_UserId() { }

}


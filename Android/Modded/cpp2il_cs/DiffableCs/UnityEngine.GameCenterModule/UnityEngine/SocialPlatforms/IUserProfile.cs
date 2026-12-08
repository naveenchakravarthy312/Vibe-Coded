namespace UnityEngine.SocialPlatforms;

[Obsolete("IUserProfile is deprecated and will be removed in a future release.", False)]
public interface IUserProfile
{

	public string id
	{
		 get { } //Length: 0
	}

	public string userName
	{
		 get { } //Length: 0
	}

	public string get_id() { }

	public string get_userName() { }

}


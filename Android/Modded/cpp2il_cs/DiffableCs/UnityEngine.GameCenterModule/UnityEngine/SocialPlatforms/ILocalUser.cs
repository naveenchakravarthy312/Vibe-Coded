namespace UnityEngine.SocialPlatforms;

[Obsolete("ILocalUser is deprecated and will be removed in a future release.", False)]
public interface ILocalUser : IUserProfile
{

	public bool authenticated
	{
		 get { } //Length: 0
	}

	public bool get_authenticated() { }

}


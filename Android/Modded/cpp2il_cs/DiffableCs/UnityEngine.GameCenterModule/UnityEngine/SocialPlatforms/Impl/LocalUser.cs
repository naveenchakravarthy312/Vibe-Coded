namespace UnityEngine.SocialPlatforms.Impl;

[Obsolete("LocalUser is deprecated and will be removed in a future release.", False)]
public class LocalUser : UserProfile, ILocalUser, IUserProfile
{
	private IUserProfile[] m_Friends; //Field offset: 0x38
	private bool m_Authenticated; //Field offset: 0x40
	private bool m_Underage; //Field offset: 0x41

	public override bool authenticated
	{
		 get { } //Length: 8
	}

	public LocalUser() { }

	public override bool get_authenticated() { }

}


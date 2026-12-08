namespace UnityEngine.SocialPlatforms.Impl;

[Obsolete("UserProfile is deprecated and will be removed in a future release.", False)]
public class UserProfile : IUserProfile
{
	protected string m_UserName; //Field offset: 0x10
	protected string m_ID; //Field offset: 0x18
	private string m_legacyID; //Field offset: 0x20
	protected bool m_IsFriend; //Field offset: 0x28
	protected UserState m_State; //Field offset: 0x2C
	protected Texture2D m_Image; //Field offset: 0x30

	public override string id
	{
		 get { } //Length: 8
	}

	public override bool isFriend
	{
		 get { } //Length: 8
	}

	public override UserState state
	{
		 get { } //Length: 8
	}

	public override string userName
	{
		 get { } //Length: 8
	}

	public UserProfile() { }

	public override string get_id() { }

	public override bool get_isFriend() { }

	public override UserState get_state() { }

	public override string get_userName() { }

	public virtual string ToString() { }

}


namespace UnityEngine.SocialPlatforms;

[Obsolete("ILeaderboard is deprecated and will be removed in a future release.", False)]
public interface ILeaderboard
{

	public string id
	{
		 get { } //Length: 0
	}

	public bool loading
	{
		 get { } //Length: 0
	}

	public Range range
	{
		 get { } //Length: 0
	}

	public TimeScope timeScope
	{
		 get { } //Length: 0
	}

	public UserScope userScope
	{
		 get { } //Length: 0
	}

	public string get_id() { }

	public bool get_loading() { }

	public Range get_range() { }

	public TimeScope get_timeScope() { }

	public UserScope get_userScope() { }

}


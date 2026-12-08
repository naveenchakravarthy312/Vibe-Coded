namespace UnityEngine.SocialPlatforms;

[Obsolete("ISocialPlatform is deprecated and will be removed in a future release.", False)]
public interface ISocialPlatform
{

	public ILocalUser localUser
	{
		 get { } //Length: 0
	}

	public ILocalUser get_localUser() { }

	public bool GetLoading(ILeaderboard board) { }

	public void ReportProgress(string achievementID, double progress, Action<Boolean> callback) { }

	public void ReportScore(long score, string board, Action<Boolean> callback) { }

	public void ShowAchievementsUI() { }

	public void ShowLeaderboardUI() { }

}


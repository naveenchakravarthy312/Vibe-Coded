namespace UnityEngine.SocialPlatforms;

[Obsolete("Local is deprecated and will be removed in a future release.", False)]
public class Local : ISocialPlatform
{
	private static LocalUser m_LocalUser; //Field offset: 0x0
	private List<UserProfile> m_Friends; //Field offset: 0x10
	private List<UserProfile> m_Users; //Field offset: 0x18
	private List<AchievementDescription> m_AchievementDescriptions; //Field offset: 0x20
	private List<Achievement> m_Achievements; //Field offset: 0x28
	private List<Leaderboard> m_Leaderboards; //Field offset: 0x30

	public override ILocalUser localUser
	{
		 get { } //Length: 152
	}

	public Local() { }

	public override ILocalUser get_localUser() { }

	public override void ReportProgress(string id, double progress, Action<Boolean> callback) { }

	public override void ReportScore(long score, string board, Action<Boolean> callback) { }

	public override void ShowAchievementsUI() { }

	public override void ShowLeaderboardUI() { }

	private override bool UnityEngine.SocialPlatforms.ISocialPlatform.GetLoading(ILeaderboard board) { }

	private bool VerifyUser() { }

}


namespace GooglePlayGames;

public class PlayGamesPlatform : ISocialPlatform
{
	[CompilerGenerated]
	private sealed class <>c__73
	{
		public static readonly <>c__73<T> <>9; //Field offset: 0x0
		public static Action<T> <>9__73_0; //Field offset: 0x0

		private static <>c__73`1() { }

		public <>c__73`1() { }

		internal void <ToOnGameThread>b__73_0(T <p0>) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass22_0
	{
		public Action<INearbyConnectionClient> callback; //Field offset: 0x10

		public <>c__DisplayClass22_0() { }

		internal void <InitializeNearby>b__0(INearbyConnectionClient client) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass26_0
	{
		public Action<Boolean> callback; //Field offset: 0x10

		public <>c__DisplayClass26_0() { }

		internal void <Authenticate>b__0(SignInStatus status) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass27_0
	{
		public Action<Boolean, String> callback; //Field offset: 0x10

		public <>c__DisplayClass27_0() { }

		internal void <Authenticate>b__0(SignInStatus status) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass38_0
	{
		public string achievementID; //Field offset: 0x10
		public double progress; //Field offset: 0x18
		public PlayGamesPlatform <>4__this; //Field offset: 0x20
		public Action<Boolean> callback; //Field offset: 0x28

		public <>c__DisplayClass38_0() { }

		internal void <ReportProgress>b__0(Achievement[] ach) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass44_0
	{
		public Action<IAchievementDescription[]> callback; //Field offset: 0x10

		public <>c__DisplayClass44_0() { }

		internal void <LoadAchievementDescriptions>b__0(Achievement[] ach) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass45_0
	{
		public Action<IAchievement[]> callback; //Field offset: 0x10

		public <>c__DisplayClass45_0() { }

		internal void <LoadAchievements>b__0(Achievement[] ach) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass49_0
	{
		public Action<IScore[]> callback; //Field offset: 0x10

		public <>c__DisplayClass49_0() { }

		internal void <LoadScores>b__0(LeaderboardScoreData scoreData) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass61_0
	{
		public PlayGamesPlatform <>4__this; //Field offset: 0x10
		public ILeaderboard board; //Field offset: 0x18
		public Action<Boolean> callback; //Field offset: 0x20

		public <>c__DisplayClass61_0() { }

		internal void <LoadScores>b__0(LeaderboardScoreData scoreData) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass69_0
	{
		public PlayGamesPlatform <>4__this; //Field offset: 0x10
		public PlayGamesLeaderboard board; //Field offset: 0x18
		public Action<Boolean> callback; //Field offset: 0x20

		public <>c__DisplayClass69_0() { }

		internal void <HandleLoadingScores>b__0(LeaderboardScoreData nextScoreData) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass72_0
	{
		public Action<T> callback; //Field offset: 0x0
		public T data; //Field offset: 0x0

		public <>c__DisplayClass72_0`1() { }

		internal void <InvokeCallbackOnGameThread>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass73_0
	{
		public Action<T> toConvert; //Field offset: 0x0

		public <>c__DisplayClass73_0`1() { }

		internal void <ToOnGameThread>b__1(T val) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass73_1
	{
		public T val; //Field offset: 0x0
		public <>c__DisplayClass73_0<T> CS$<>8__locals1; //Field offset: 0x0

		public <>c__DisplayClass73_1`1() { }

		internal void <ToOnGameThread>b__2() { }

	}

	private static PlayGamesPlatform sInstance; //Field offset: 0x0
	private static bool sNearbyInitializePending; //Field offset: 0x8
	private static INearbyConnectionClient sNearbyConnectionClient; //Field offset: 0x10
	private PlayGamesLocalUser mLocalUser; //Field offset: 0x10
	private IPlayGamesClient mClient; //Field offset: 0x18
	private string mDefaultLbUi; //Field offset: 0x20
	private Dictionary<String, String> mIdMap; //Field offset: 0x28

	public static bool DebugLogEnabled
	{
		 get { } //Length: 136
		 set { } //Length: 144
	}

	public IEventsClient Events
	{
		 get { } //Length: 164
	}

	public static PlayGamesPlatform Instance
	{
		 get { } //Length: 228
	}

	public override ILocalUser localUser
	{
		 get { } //Length: 8
	}

	public static INearbyConnectionClient Nearby
	{
		 get { } //Length: 148
	}

	public ISavedGameClient SavedGame
	{
		 get { } //Length: 164
	}

	internal PlayGamesPlatform(IPlayGamesClient client) { }

	private PlayGamesPlatform() { }

	public static PlayGamesPlatform Activate() { }

	public void AddIdMapping(string fromId, string toId) { }

	public void AskForLoadFriendsResolution(Action<UIStatus> callback) { }

	public override void Authenticate(ILocalUser unused, Action<Boolean, String> callback) { }

	public override void Authenticate(ILocalUser unused, Action<Boolean> callback) { }

	public void Authenticate(Action<SignInStatus> callback) { }

	public override IAchievement CreateAchievement() { }

	public override ILeaderboard CreateLeaderboard() { }

	public static bool get_DebugLogEnabled() { }

	public IEventsClient get_Events() { }

	public static PlayGamesPlatform get_Instance() { }

	public override ILocalUser get_localUser() { }

	public static INearbyConnectionClient get_Nearby() { }

	public ISavedGameClient get_SavedGame() { }

	internal IUserProfile[] GetFriends() { }

	public void GetFriendsListVisibility(bool forceReload, Action<FriendsListVisibilityStatus> callback) { }

	public LoadFriendsStatus GetLastLoadFriendsStatus() { }

	public override bool GetLoading(ILeaderboard board) { }

	public void GetPlayerStats(Action<CommonStatusCodes, PlayerStats> callback) { }

	public string GetUserDisplayName() { }

	public string GetUserId() { }

	public string GetUserImageUrl() { }

	internal void HandleLoadingScores(PlayGamesLeaderboard board, LeaderboardScoreData scoreData, Action<Boolean> callback) { }

	public void IncrementAchievement(string achievementID, int steps, Action<Boolean> callback) { }

	public static void InitializeNearby(Action<INearbyConnectionClient> callback) { }

	private static void InvokeCallbackOnGameThread(Action<T> callback, T data) { }

	public bool IsAuthenticated() { }

	public override void LoadAchievementDescriptions(Action<IAchievementDescription[]> callback) { }

	public override void LoadAchievements(Action<IAchievement[]> callback) { }

	public void LoadFriends(int pageSize, bool forceReload, Action<LoadFriendsStatus> callback) { }

	public override void LoadFriends(ILocalUser user, Action<Boolean> callback) { }

	public void LoadMoreFriends(int pageSize, Action<LoadFriendsStatus> callback) { }

	public void LoadMoreScores(ScorePageToken token, int rowCount, Action<LeaderboardScoreData> callback) { }

	public override void LoadScores(string leaderboardId, Action<IScore[]> callback) { }

	public void LoadScores(string leaderboardId, LeaderboardStart start, int rowCount, LeaderboardCollection collection, LeaderboardTimeSpan timeSpan, Action<LeaderboardScoreData> callback) { }

	public override void LoadScores(ILeaderboard board, Action<Boolean> callback) { }

	public override void LoadUsers(String[] userIds, Action<IUserProfile[]> callback) { }

	public void ManuallyAuthenticate(Action<SignInStatus> callback) { }

	private string MapId(string id) { }

	internal static int progressToSteps(double progress, int totalSteps) { }

	public override void ReportProgress(string achievementID, double progress, Action<Boolean> callback) { }

	public override void ReportScore(long score, string board, Action<Boolean> callback) { }

	public void ReportScore(long score, string board, string metadata, Action<Boolean> callback) { }

	public void RequestRecallAccess(Action<RecallAccess> callback) { }

	public void RequestServerSideAccess(bool forceRefreshToken, Action<String> callback) { }

	public void RequestServerSideAccess(bool forceRefreshToken, List<AuthScope> scopes, Action<AuthResponse> callback) { }

	public void RevealAchievement(string achievementID, Action<Boolean> callback = null) { }

	public static void set_DebugLogEnabled(bool value) { }

	public void SetDefaultLeaderboardForUI(string lbid) { }

	public void SetStepsAtLeast(string achievementID, int steps, Action<Boolean> callback) { }

	public void ShowAchievementsUI(Action<UIStatus> callback) { }

	public override void ShowAchievementsUI() { }

	public void ShowCompareProfileWithAlternativeNameHintsUI(string userId, string otherPlayerInGameName, string currentPlayerInGameName, Action<UIStatus> callback) { }

	public void ShowLeaderboardUI(string leaderboardId, LeaderboardTimeSpan span, Action<UIStatus> callback) { }

	public void ShowLeaderboardUI(string leaderboardId, Action<UIStatus> callback) { }

	public void ShowLeaderboardUI(string leaderboardId) { }

	public override void ShowLeaderboardUI() { }

	private static Action<T> ToOnGameThread(Action<T> toConvert) { }

	public void UnlockAchievement(string achievementID, Action<Boolean> callback = null) { }

}


namespace GooglePlayGames.BasicApi;

public class DummyClient : IPlayGamesClient
{

	public DummyClient() { }

	public override void AskForLoadFriendsResolution(Action<UIStatus> callback) { }

	public override void Authenticate(Action<SignInStatus> callback) { }

	public override IEventsClient GetEventsClient() { }

	public override IUserProfile[] GetFriends() { }

	public override void GetFriendsListVisibility(bool forceReload, Action<FriendsListVisibilityStatus> callback) { }

	public override LoadFriendsStatus GetLastLoadFriendsStatus() { }

	public override void GetPlayerStats(Action<CommonStatusCodes, PlayerStats> callback) { }

	public override ISavedGameClient GetSavedGameClient() { }

	public override string GetUserDisplayName() { }

	public override string GetUserId() { }

	public override string GetUserImageUrl() { }

	public override void IncrementAchievement(string achId, int steps, Action<Boolean> callback) { }

	public override bool IsAuthenticated() { }

	public override int LeaderboardMaxResults() { }

	public override void LoadAchievements(Action<Achievement[]> callback) { }

	public override void LoadFriends(Action<Boolean> callback) { }

	public override void LoadFriends(int pageSize, bool forceReload, Action<LoadFriendsStatus> callback) { }

	public override void LoadMoreFriends(int pageSize, Action<LoadFriendsStatus> callback) { }

	public override void LoadMoreScores(ScorePageToken token, int rowCount, Action<LeaderboardScoreData> callback) { }

	public override void LoadScores(string leaderboardId, LeaderboardStart start, int rowCount, LeaderboardCollection collection, LeaderboardTimeSpan timeSpan, Action<LeaderboardScoreData> callback) { }

	public override void LoadUsers(String[] userIds, Action<IUserProfile[]> callback) { }

	private static void LogUsage() { }

	public override void ManuallyAuthenticate(Action<SignInStatus> callback) { }

	public override void RequestRecallAccessToken(Action<RecallAccess> callback) { }

	public override void RequestServerSideAccess(bool forceRefreshToken, List<AuthScope> scopes, Action<AuthResponse> callback) { }

	public override void RequestServerSideAccess(bool forceRefreshToken, Action<String> callback) { }

	public override void RevealAchievement(string achId, Action<Boolean> callback) { }

	public override void SetStepsAtLeast(string achId, int steps, Action<Boolean> callback) { }

	public override void ShowAchievementsUI(Action<UIStatus> callback) { }

	public override void ShowCompareProfileWithAlternativeNameHintsUI(string userId, string otherPlayerInGameName, string currentPlayerInGameName, Action<UIStatus> callback) { }

	public override void ShowLeaderboardUI(string leaderboardId, LeaderboardTimeSpan span, Action<UIStatus> callback) { }

	public override void SubmitScore(string leaderboardId, long score, Action<Boolean> callback) { }

	public override void SubmitScore(string leaderboardId, long score, string metadata, Action<Boolean> callback) { }

	public override void UnlockAchievement(string achId, Action<Boolean> callback) { }

}


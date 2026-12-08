namespace GooglePlayGames.BasicApi;

public interface IPlayGamesClient
{

	public void AskForLoadFriendsResolution(Action<UIStatus> callback) { }

	public void Authenticate(Action<SignInStatus> callback) { }

	public IEventsClient GetEventsClient() { }

	public IUserProfile[] GetFriends() { }

	public void GetFriendsListVisibility(bool forceReload, Action<FriendsListVisibilityStatus> callback) { }

	public LoadFriendsStatus GetLastLoadFriendsStatus() { }

	public void GetPlayerStats(Action<CommonStatusCodes, PlayerStats> callback) { }

	public ISavedGameClient GetSavedGameClient() { }

	public string GetUserDisplayName() { }

	public string GetUserId() { }

	public string GetUserImageUrl() { }

	public void IncrementAchievement(string achievementId, int steps, Action<Boolean> successOrFailureCalllback) { }

	public bool IsAuthenticated() { }

	public int LeaderboardMaxResults() { }

	public void LoadAchievements(Action<Achievement[]> callback) { }

	public void LoadFriends(int pageSize, bool forceReload, Action<LoadFriendsStatus> callback) { }

	public void LoadFriends(Action<Boolean> callback) { }

	public void LoadMoreFriends(int pageSize, Action<LoadFriendsStatus> callback) { }

	public void LoadMoreScores(ScorePageToken token, int rowCount, Action<LeaderboardScoreData> callback) { }

	public void LoadScores(string leaderboardId, LeaderboardStart start, int rowCount, LeaderboardCollection collection, LeaderboardTimeSpan timeSpan, Action<LeaderboardScoreData> callback) { }

	public void LoadUsers(String[] userIds, Action<IUserProfile[]> callback) { }

	public void ManuallyAuthenticate(Action<SignInStatus> callback) { }

	public void RequestRecallAccessToken(Action<RecallAccess> callback) { }

	public void RequestServerSideAccess(bool forceRefreshToken, List<AuthScope> scopes, Action<AuthResponse> callback) { }

	public void RequestServerSideAccess(bool forceRefreshToken, Action<String> callback) { }

	public void RevealAchievement(string achievementId, Action<Boolean> successOrFailureCalllback) { }

	public void SetStepsAtLeast(string achId, int steps, Action<Boolean> callback) { }

	public void ShowAchievementsUI(Action<UIStatus> callback) { }

	public void ShowCompareProfileWithAlternativeNameHintsUI(string otherUserId, string otherPlayerInGameName, string currentPlayerInGameName, Action<UIStatus> callback) { }

	public void ShowLeaderboardUI(string leaderboardId, LeaderboardTimeSpan span, Action<UIStatus> callback) { }

	public void SubmitScore(string leaderboardId, long score, Action<Boolean> successOrFailureCalllback) { }

	public void SubmitScore(string leaderboardId, long score, string metadata, Action<Boolean> successOrFailureCalllback) { }

	public void UnlockAchievement(string achievementId, Action<Boolean> successOrFailureCalllback) { }

}


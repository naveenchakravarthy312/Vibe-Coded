namespace GooglePlayGames.Android;

public class AndroidClient : IPlayGamesClient
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action<Achievement[]> <>9__20_1; //Field offset: 0x8

		private static <>c() { }

		public <>c() { }

		internal void <SignInOnResult>b__20_1(Achievement[] ignore) { }

	}

	[CompilerGenerated]
	private sealed class <>c__26
	{
		public static readonly <>c__26<T> <>9; //Field offset: 0x0
		public static Action<T> <>9__26_0; //Field offset: 0x0

		private static <>c__26`1() { }

		public <>c__26`1() { }

		internal void <AsOnGameThreadCallback>b__26_0(T <p0>) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass19_0
	{
		public AndroidClient <>4__this; //Field offset: 0x10
		public Action<SignInStatus> callback; //Field offset: 0x18

		public <>c__DisplayClass19_0() { }

		internal void <Authenticate>b__0(AndroidJavaObject authenticationResult) { }

		internal void <Authenticate>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass20_0
	{
		public AndroidClient <>4__this; //Field offset: 0x10
		public Action<SignInStatus> callback; //Field offset: 0x18
		public AndroidJavaObject taskGetPlayer; //Field offset: 0x20

		public <>c__DisplayClass20_0() { }

		internal void <SignInOnResult>b__0(AndroidJavaObject completeTask) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass21_0
	{
		public Action<String> callback; //Field offset: 0x10

		public <>c__DisplayClass21_0() { }

		internal void <RequestServerSideAccess>b__0(string authCode) { }

		internal void <RequestServerSideAccess>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass22_0
	{
		public Action<AuthResponse> callback; //Field offset: 0x10
		public AndroidClient <>4__this; //Field offset: 0x18

		public <>c__DisplayClass22_0() { }

		internal void <RequestServerSideAccess>b__0(AndroidJavaObject result) { }

		internal void <RequestServerSideAccess>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass25_0
	{
		public Action<RecallAccess> callback; //Field offset: 0x10

		public <>c__DisplayClass25_0() { }

		internal void <RequestRecallAccessToken>b__0(AndroidJavaObject recallAccess) { }

		internal void <RequestRecallAccessToken>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass26_0
	{
		public Action<T> callback; //Field offset: 0x0

		public <>c__DisplayClass26_0`1() { }

		internal void <AsOnGameThreadCallback>b__1(T result) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass27_0
	{
		public Action callback; //Field offset: 0x10

		public <>c__DisplayClass27_0() { }

		internal void <InvokeCallbackOnGameThread>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass28_0
	{
		public Action<T> callback; //Field offset: 0x0
		public T data; //Field offset: 0x0

		public <>c__DisplayClass28_0`1() { }

		internal void <InvokeCallbackOnGameThread>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass29_0
	{
		public Action<T1, T2> toInvokeOnGameThread; //Field offset: 0x0

		public <>c__DisplayClass29_0`2() { }

		internal void <AsOnGameThreadCallback>b__0(T1 result1, T2 result2) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass29_1
	{
		public T1 result1; //Field offset: 0x0
		public T2 result2; //Field offset: 0x0
		public <>c__DisplayClass29_0<T1, T2> CS$<>8__locals1; //Field offset: 0x0

		public <>c__DisplayClass29_1`2() { }

		internal void <AsOnGameThreadCallback>b__1() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass30_0
	{
		public Action<T1, T2> callback; //Field offset: 0x0
		public T1 t1; //Field offset: 0x0
		public T2 t2; //Field offset: 0x0

		public <>c__DisplayClass30_0`2() { }

		internal void <InvokeCallbackOnGameThread>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass33_0
	{
		public AndroidClient <>4__this; //Field offset: 0x10
		public Action<Boolean> callback; //Field offset: 0x18
		public int pageSize; //Field offset: 0x20

		public <>c__DisplayClass33_0() { }

		internal void <LoadAllFriends>b__0(LoadFriendsStatus result) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass36_0
	{
		public AndroidClient <>4__this; //Field offset: 0x10
		public Action<LoadFriendsStatus> callback; //Field offset: 0x18

		public <>c__DisplayClass36_0() { }

		internal void <LoadFriendsPaginated>b__0(AndroidJavaObject annotatedData) { }

		internal void <LoadFriendsPaginated>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass36_1
	{
		public AndroidJavaObject exception; //Field offset: 0x10
		public <>c__DisplayClass36_0 CS$<>8__locals1; //Field offset: 0x18

		public <>c__DisplayClass36_1() { }

		internal void <LoadFriendsPaginated>b__2(bool resolutionRequired) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass39_0
	{
		public Action<UIStatus> callback; //Field offset: 0x10
		public AndroidClient <>4__this; //Field offset: 0x18

		public <>c__DisplayClass39_0() { }

		internal void <AskForLoadFriendsResolution>b__0(AndroidJavaObject annotatedData) { }

		internal void <AskForLoadFriendsResolution>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass39_1
	{
		public AndroidJavaObject exception; //Field offset: 0x10
		public <>c__DisplayClass39_0 CS$<>8__locals1; //Field offset: 0x18

		public <>c__DisplayClass39_1() { }

		internal void <AskForLoadFriendsResolution>b__2(bool resolutionRequired) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass41_0
	{
		public Action<FriendsListVisibilityStatus> callback; //Field offset: 0x10

		public <>c__DisplayClass41_0() { }

		internal void <GetFriendsListVisibility>b__0(AndroidJavaObject annotatedData) { }

		internal void <GetFriendsListVisibility>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass46_0
	{
		public Action<CommonStatusCodes, PlayerStats> callback; //Field offset: 0x10
		public AndroidClient <>4__this; //Field offset: 0x18

		public <>c__DisplayClass46_0() { }

		internal void <GetPlayerStats>b__0(AndroidJavaObject annotatedData) { }

		internal void <GetPlayerStats>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass47_0
	{
		public String[] userIds; //Field offset: 0x10
		public Action<IUserProfile[]> callback; //Field offset: 0x18
		public IUserProfile[] users; //Field offset: 0x20
		public int count; //Field offset: 0x28
		public object countLock; //Field offset: 0x30
		public int resultCount; //Field offset: 0x38
		public Action<AndroidJavaObject> <>9__0; //Field offset: 0x40

		public <>c__DisplayClass47_0() { }

		internal void <LoadUsers>b__0(AndroidJavaObject annotatedData) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass47_1
	{
		public int i; //Field offset: 0x10
		public <>c__DisplayClass47_0 CS$<>8__locals1; //Field offset: 0x18

		public <>c__DisplayClass47_1() { }

		internal void <LoadUsers>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass48_0
	{
		public Action<Achievement[]> callback; //Field offset: 0x10

		public <>c__DisplayClass48_0() { }

		internal void <LoadAchievements>b__0(AndroidJavaObject annotatedData) { }

		internal void <LoadAchievements>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass56_0
	{
		public Action<LeaderboardScoreData> callback; //Field offset: 0x10
		public AndroidClient <>4__this; //Field offset: 0x18
		public string leaderboardId; //Field offset: 0x20
		public LeaderboardCollection collection; //Field offset: 0x28
		public LeaderboardTimeSpan timeSpan; //Field offset: 0x2C

		public <>c__DisplayClass56_0() { }

		internal void <LoadScores>b__0(AndroidJavaObject annotatedData) { }

		internal void <LoadScores>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass56_1
	{
		public AndroidJavaObject exception; //Field offset: 0x10
		public <>c__DisplayClass56_0 CS$<>8__locals1; //Field offset: 0x18

		public <>c__DisplayClass56_1() { }

		internal void <LoadScores>b__2(bool resolutionRequired) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass57_0
	{
		public Action<LeaderboardScoreData> callback; //Field offset: 0x10
		public AndroidClient <>4__this; //Field offset: 0x18
		public ScorePageToken token; //Field offset: 0x20

		public <>c__DisplayClass57_0() { }

		internal void <LoadMoreScores>b__0(AndroidJavaObject annotatedData) { }

		internal void <LoadMoreScores>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass57_1
	{
		public AndroidJavaObject exception; //Field offset: 0x10
		public <>c__DisplayClass57_0 CS$<>8__locals1; //Field offset: 0x18

		public <>c__DisplayClass57_1() { }

		internal void <LoadMoreScores>b__2(bool resolutionRequired) { }

	}

	private enum AuthState
	{
		Unauthenticated = 0,
		Authenticated = 1,
	}

	private static readonly string PlayGamesSdkClassName; //Field offset: 0x0
	private static string TasksClassName; //Field offset: 0x8
	private readonly object GameServicesLock; //Field offset: 0x10
	private readonly object AuthStateLock; //Field offset: 0x18
	private ISavedGameClient mSavedGameClient; //Field offset: 0x20
	private IEventsClient mEventsClient; //Field offset: 0x28
	private Player mUser; //Field offset: 0x30
	private AuthState mAuthState; //Field offset: 0x38
	private IUserProfile[] mFriends; //Field offset: 0x40
	private LoadFriendsStatus mLastLoadFriendsStatus; //Field offset: 0x48
	private AndroidJavaClass mGamesClass; //Field offset: 0x50
	private AndroidJavaObject mFriendsResolutionException; //Field offset: 0x58
	private readonly int mLeaderboardMaxResults; //Field offset: 0x60
	private readonly int mFriendsMaxResults; //Field offset: 0x64

	private static AndroidClient() { }

	internal AndroidClient() { }

	public override void AskForLoadFriendsResolution(Action<UIStatus> callback) { }

	private static Action<T1, T2> AsOnGameThreadCallback(Action<T1, T2> toInvokeOnGameThread) { }

	private static Action<T> AsOnGameThreadCallback(Action<T> callback) { }

	public override void Authenticate(Action<SignInStatus> callback) { }

	private void Authenticate(bool isAutoSignIn, Action<SignInStatus> callback) { }

	private LeaderboardScoreData CreateLeaderboardScoreData(string leaderboardId, LeaderboardCollection collection, LeaderboardTimeSpan timespan, ResponseStatus status, AndroidJavaObject leaderboardScoresJava) { }

	private AndroidJavaObject getAchievementsClient() { }

	public override IEventsClient GetEventsClient() { }

	public override IUserProfile[] GetFriends() { }

	public override void GetFriendsListVisibility(bool forceReload, Action<FriendsListVisibilityStatus> callback) { }

	private AndroidJavaObject getGamesSignInClient() { }

	private AndroidJavaObject getJavaScopeEnum(AuthScope scope) { }

	public override LoadFriendsStatus GetLastLoadFriendsStatus() { }

	private AndroidJavaObject getLeaderboardsClient() { }

	private AndroidJavaObject getPlayersClient() { }

	public override void GetPlayerStats(Action<CommonStatusCodes, PlayerStats> callback) { }

	private AndroidJavaObject getPlayerStatsClient() { }

	private AndroidJavaObject getRecallClient() { }

	public override ISavedGameClient GetSavedGameClient() { }

	public override string GetUserDisplayName() { }

	public override string GetUserId() { }

	public override string GetUserImageUrl() { }

	public override void IncrementAchievement(string achId, int steps, Action<Boolean> callback) { }

	private static void InitializeSdk() { }

	private static void InvokeCallbackOnGameThread(Action callback) { }

	private static void InvokeCallbackOnGameThread(Action<T> callback, T data) { }

	private static void InvokeCallbackOnGameThread(Action<T1, T2> callback, T1 t1, T2 t2) { }

	private static bool IsApiException(AndroidJavaObject exception) { }

	public override bool IsAuthenticated() { }

	public override int LeaderboardMaxResults() { }

	public override void LoadAchievements(Action<Achievement[]> callback) { }

	private void LoadAllFriends(int pageSize, bool forceReload, bool loadMore, Action<Boolean> callback) { }

	public override void LoadFriends(Action<Boolean> callback) { }

	public override void LoadFriends(int pageSize, bool forceReload, Action<LoadFriendsStatus> callback) { }

	private void LoadFriendsPaginated(int pageSize, bool isLoadMore, bool forceReload, Action<LoadFriendsStatus> callback) { }

	public override void LoadMoreFriends(int pageSize, Action<LoadFriendsStatus> callback) { }

	public override void LoadMoreScores(ScorePageToken token, int rowCount, Action<LeaderboardScoreData> callback) { }

	public override void LoadScores(string leaderboardId, LeaderboardStart start, int rowCount, LeaderboardCollection collection, LeaderboardTimeSpan timeSpan, Action<LeaderboardScoreData> callback) { }

	public override void LoadUsers(String[] userIds, Action<IUserProfile[]> callback) { }

	public override void ManuallyAuthenticate(Action<SignInStatus> callback) { }

	public override void RequestRecallAccessToken(Action<RecallAccess> callback) { }

	public override void RequestServerSideAccess(bool forceRefreshToken, Action<String> callback) { }

	public override void RequestServerSideAccess(bool forceRefreshToken, List<AuthScope> scopes, Action<AuthResponse> callback) { }

	public override void RevealAchievement(string achId, Action<Boolean> callback) { }

	public override void SetStepsAtLeast(string achId, int steps, Action<Boolean> callback) { }

	public override void ShowAchievementsUI(Action<UIStatus> callback) { }

	public override void ShowCompareProfileWithAlternativeNameHintsUI(string playerId, string otherPlayerInGameName, string currentPlayerInGameName, Action<UIStatus> callback) { }

	public override void ShowLeaderboardUI(string leaderboardId, LeaderboardTimeSpan span, Action<UIStatus> callback) { }

	private void SignInOnResult(bool isAuthenticated, Action<SignInStatus> callback) { }

	public override void SubmitScore(string leaderboardId, long score, Action<Boolean> callback) { }

	public override void SubmitScore(string leaderboardId, long score, string metadata, Action<Boolean> callback) { }

	private AuthResponse ToAuthResponse(AndroidJavaObject result) { }

	public override void UnlockAchievement(string achId, Action<Boolean> callback) { }

}


namespace GooglePlayGames.Android;

internal class AndroidHelperFragment
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass10_0
	{
		public Action<SelectUIStatus, ISavedGameMetadata> cb; //Field offset: 0x10

		public <>c__DisplayClass10_0() { }

		internal void <ShowSelectSnapshotUI>b__0(AndroidJavaObject result) { }

		internal void <ShowSelectSnapshotUI>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass3_0
	{
		public Action<UIStatus> cb; //Field offset: 0x10

		public <>c__DisplayClass3_0() { }

		internal void <ShowAchievementsUI>b__0(int uiCode) { }

		internal void <ShowAchievementsUI>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass5_0
	{
		public Action<UIStatus> cb; //Field offset: 0x10

		public <>c__DisplayClass5_0() { }

		internal void <ShowAllLeaderboardsUI>b__0(int uiCode) { }

		internal void <ShowAllLeaderboardsUI>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass6_0
	{
		public Action<UIStatus> cb; //Field offset: 0x10

		public <>c__DisplayClass6_0() { }

		internal void <ShowLeaderboardUI>b__0(int uiCode) { }

		internal void <ShowLeaderboardUI>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass7_0
	{
		public Action<UIStatus> cb; //Field offset: 0x10

		public <>c__DisplayClass7_0() { }

		internal void <ShowCompareProfileWithAlternativeNameHintsUI>b__0(int uiCode) { }

		internal void <ShowCompareProfileWithAlternativeNameHintsUI>b__1(AndroidJavaObject exception) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass9_0
	{
		public Action<UIStatus> cb; //Field offset: 0x10

		public <>c__DisplayClass9_0() { }

		internal void <AskForLoadFriendsResolution>b__0(int uiCode) { }

		internal void <AskForLoadFriendsResolution>b__1(AndroidJavaObject exception) { }

	}

	private const string HelperFragmentClass = "com.google.games.bridge.HelperFragment"; //Field offset: 0x0

	public AndroidHelperFragment() { }

	public static void AskForLoadFriendsResolution(AndroidJavaObject friendsSharingConsentException, Action<UIStatus> cb) { }

	public static AndroidJavaObject GetActivity() { }

	public static AndroidJavaObject GetDefaultPopupView() { }

	public static void IsResolutionRequired(AndroidJavaObject friendsSharingConsentException, Action<Boolean> cb) { }

	public static void ShowAchievementsUI(Action<UIStatus> cb) { }

	public static void ShowAllLeaderboardsUI(Action<UIStatus> cb) { }

	public static void ShowCaptureOverlayUI() { }

	public static void ShowCompareProfileWithAlternativeNameHintsUI(string playerId, string otherPlayerInGameName, string currentPlayerInGameName, Action<UIStatus> cb) { }

	public static void ShowLeaderboardUI(string leaderboardId, LeaderboardTimeSpan timeSpan, Action<UIStatus> cb) { }

	public static void ShowSelectSnapshotUI(bool showCreateSaveUI, bool showDeleteSaveUI, int maxDisplayedSavedGames, string uiTitle, Action<SelectUIStatus, ISavedGameMetadata> cb) { }

}


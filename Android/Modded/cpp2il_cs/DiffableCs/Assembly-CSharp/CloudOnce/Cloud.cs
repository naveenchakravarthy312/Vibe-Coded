namespace CloudOnce;

public static class Cloud
{
	private static readonly CloudOnceEvents s_cloudOnceEvents; //Field offset: 0x0
	private static Interval s_autoLoadInterval; //Field offset: 0x8
	private static bool s_isProviderInitialized; //Field offset: 0xC
	[CompilerGenerated]
	private static GenericLeaderboardsWrapper <Leaderboards>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	private static GenericAchievementsWrapper <Achievements>k__BackingField; //Field offset: 0x18

	public static event UnityAction<Boolean> OnCloudLoadComplete
	{
		 add { } //Length: 104
		 remove { } //Length: 104
	}

	public static event UnityAction<Boolean> OnCloudSaveComplete
	{
		 add { } //Length: 104
		 remove { } //Length: 104
	}

	public static event UnityAction OnInitializeComplete
	{
		 add { } //Length: 104
		 remove { } //Length: 104
	}

	public static event UnityAction<String[]> OnNewCloudValues
	{
		 add { } //Length: 104
		 remove { } //Length: 104
	}

	public static event UnityAction<Texture2D> OnPlayerImageDownloaded
	{
		 add { } //Length: 104
		 remove { } //Length: 104
	}

	public static event UnityAction<Boolean> OnSignedInChanged
	{
		 add { } //Length: 104
		 remove { } //Length: 104
	}

	public static event UnityAction OnSignInFailed
	{
		 add { } //Length: 104
		 remove { } //Length: 104
	}

	public private static GenericAchievementsWrapper Achievements
	{
		[CompilerGenerated]
		 get { } //Length: 88
		[CompilerGenerated]
		private set { } //Length: 96
	}

	public static Interval AutoLoadInterval
	{
		 get { } //Length: 88
		 set { } //Length: 92
	}

	public static bool CloudSaveEnabled
	{
		 get { } //Length: 200
		 set { } //Length: 208
	}

	public static bool IsSignedIn
	{
		 get { } //Length: 200
	}

	public private static GenericLeaderboardsWrapper Leaderboards
	{
		[CompilerGenerated]
		 get { } //Length: 88
		[CompilerGenerated]
		private set { } //Length: 96
	}

	public static string PlayerDisplayName
	{
		 get { } //Length: 200
	}

	public static string PlayerID
	{
		 get { } //Length: 200
	}

	public static Texture2D PlayerImage
	{
		 get { } //Length: 200
	}

	private static ICloudProvider Provider
	{
		private get { } //Length: 260
	}

	public static string ServiceName
	{
		 get { } //Length: 196
	}

	public static ICloudStorageProvider Storage
	{
		 get { } //Length: 200
	}

	private static Cloud() { }

	public static void add_OnCloudLoadComplete(UnityAction<Boolean> value) { }

	public static void add_OnCloudSaveComplete(UnityAction<Boolean> value) { }

	public static void add_OnInitializeComplete(UnityAction value) { }

	public static void add_OnNewCloudValues(UnityAction<String[]> value) { }

	public static void add_OnPlayerImageDownloaded(UnityAction<Texture2D> value) { }

	public static void add_OnSignedInChanged(UnityAction<Boolean> value) { }

	public static void add_OnSignInFailed(UnityAction value) { }

	[CompilerGenerated]
	public static GenericAchievementsWrapper get_Achievements() { }

	public static Interval get_AutoLoadInterval() { }

	public static bool get_CloudSaveEnabled() { }

	public static bool get_IsSignedIn() { }

	[CompilerGenerated]
	public static GenericLeaderboardsWrapper get_Leaderboards() { }

	public static string get_PlayerDisplayName() { }

	public static string get_PlayerID() { }

	public static Texture2D get_PlayerImage() { }

	private static ICloudProvider get_Provider() { }

	public static string get_ServiceName() { }

	public static ICloudStorageProvider get_Storage() { }

	public static void Initialize(bool activateCloudSave = true, bool autoSignIn = true, bool autoCloudLoad = true) { }

	public static void LoadUsers(String[] userIDs, Action<IUserProfile[]> callback) { }

	public static void remove_OnCloudLoadComplete(UnityAction<Boolean> value) { }

	public static void remove_OnCloudSaveComplete(UnityAction<Boolean> value) { }

	public static void remove_OnInitializeComplete(UnityAction value) { }

	public static void remove_OnNewCloudValues(UnityAction<String[]> value) { }

	public static void remove_OnPlayerImageDownloaded(UnityAction<Texture2D> value) { }

	public static void remove_OnSignedInChanged(UnityAction<Boolean> value) { }

	public static void remove_OnSignInFailed(UnityAction value) { }

	[CompilerGenerated]
	private static void set_Achievements(GenericAchievementsWrapper value) { }

	public static void set_AutoLoadInterval(Interval value) { }

	public static void set_CloudSaveEnabled(bool value) { }

	[CompilerGenerated]
	private static void set_Leaderboards(GenericLeaderboardsWrapper value) { }

	public static void SignIn(bool autoCloudLoad = true, UnityAction<Boolean> callback = null) { }

	public static void SignOut() { }

}


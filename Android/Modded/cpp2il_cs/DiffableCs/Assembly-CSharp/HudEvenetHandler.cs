//Type is in global namespace

public class HudEvenetHandler : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Func<Boolean> <>9__120_0; //Field offset: 0x8
		public static Action<Boolean> <>9__128_0; //Field offset: 0x10
		public static Action<Boolean> <>9__131_0; //Field offset: 0x18

		private static <>c() { }

		public <>c() { }

		internal void <CloseDailyRewardsWindow>b__128_0(bool _callback) { }

		internal void <CloseOfflieEarning>b__131_0(bool _callback) { }

		internal bool <StartCheckLeaderboard>b__120_0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass168_0
	{
		private struct <<ShowRanks>b__0>d : IAsyncStateMachine
		{
			public int <>1__state; //Field offset: 0x0
			public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
			public bool _callback; //Field offset: 0x28
			public <>c__DisplayClass168_0 <>4__this; //Field offset: 0x30
			private string <ourRankKey>5__2; //Field offset: 0x38
			private TaskAwaiter<IApiLeaderboardRecord> <>u__1; //Field offset: 0x40
			private TaskAwaiter<IApiLeaderboardRecordList> <>u__2; //Field offset: 0x48

			private override void MoveNext() { }

			[DebuggerHidden]
			private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

		}

		public HudEvenetHandler <>4__this; //Field offset: 0x10
		public IApiLeaderboardRecordList result; //Field offset: 0x18

		public <>c__DisplayClass168_0() { }

		[AsyncStateMachine(typeof(<<ShowRanks>b__0>d))]
		internal void <ShowRanks>b__0(bool _callback) { }

	}

	[CompilerGenerated]
	private struct <CheckRanksForGivenTime>d__160 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
		public HudEvenetHandler <>4__this; //Field offset: 0x28
		private TaskAwaiter<IApiLeaderboardRecord> <>u__1; //Field offset: 0x30
		private TaskAwaiter <>u__2; //Field offset: 0x38

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private sealed class <CountDowntimeInSeconds>d__162 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public HudEvenetHandler <>4__this; //Field offset: 0x20

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <CountDowntimeInSeconds>d__162(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private sealed class <CountDownWithAction>d__163 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public float variable; //Field offset: 0x20
		public Action<Boolean> _callback; //Field offset: 0x28

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <CountDownWithAction>d__163(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private sealed class <OfflineEarningParticle>d__132 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public HudEvenetHandler <>4__this; //Field offset: 0x20
		public bool particleState; //Field offset: 0x28
		public double prize; //Field offset: 0x30

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <OfflineEarningParticle>d__132(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private sealed class <OpenEventRewardWindow>d__206 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public HudEvenetHandler <>4__this; //Field offset: 0x20

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <OpenEventRewardWindow>d__206(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private struct <OpenTournamentWindow>d__172 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
		public bool fromUI; //Field offset: 0x28
		public HudEvenetHandler <>4__this; //Field offset: 0x30
		private TaskAwaiter <>u__1; //Field offset: 0x38

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private sealed class <SendUpdateGameInfoCoroutine>d__244 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public HudEvenetHandler <>4__this; //Field offset: 0x20
		public int turn; //Field offset: 0x28

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <SendUpdateGameInfoCoroutine>d__244(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private struct <ShowMyRank>d__166 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
		public HudEvenetHandler <>4__this; //Field offset: 0x28
		public bool forceShow; //Field offset: 0x30
		private TaskAwaiter <>u__1; //Field offset: 0x38
		private IApiLeaderboardRecord <ourResult>5__2; //Field offset: 0x40
		private string <ourRankKey>5__3; //Field offset: 0x48
		private TaskAwaiter<IApiLeaderboardRecord> <>u__2; //Field offset: 0x50
		private TaskAwaiter<IApiLeaderboardRecordList> <>u__3; //Field offset: 0x58

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private struct <ShowRanks>d__168 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
		public HudEvenetHandler <>4__this; //Field offset: 0x28

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private sealed class <StartCheckLeaderboard>d__120 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public HudEvenetHandler <>4__this; //Field offset: 0x20

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <StartCheckLeaderboard>d__120(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	public static HudEvenetHandler ins; //Field offset: 0x0
	private const int maxUpdateTry = 5; //Field offset: 0x0
	public static string offlineLBFile; //Field offset: 0x8
	public static string offlineLBFileMyRank; //Field offset: 0x10
	public GameObject speedXTwoWindow; //Field offset: 0x20
	public GameObject speedTapToClose; //Field offset: 0x28
	public GameObject speedTitle; //Field offset: 0x30
	public GameObject speedExit; //Field offset: 0x38
	public GameObject CurrencyExchangeWindow; //Field offset: 0x40
	public GameObject DiamondShopWindow; //Field offset: 0x48
	public GameObject luckySpinWindow; //Field offset: 0x50
	public GameObject luckySpinTag; //Field offset: 0x58
	public GameObject tournamentWindow; //Field offset: 0x60
	public GameObject shopWindow; //Field offset: 0x68
	public GameObject ufoWindow; //Field offset: 0x70
	public GameObject ufoWindoVsOffer; //Field offset: 0x78
	public GameObject BoosterWindow; //Field offset: 0x80
	public GameObject QuestWindows; //Field offset: 0x88
	public GameObject BoostsWindow; //Field offset: 0x90
	public GameObject MemberWindow; //Field offset: 0x98
	public GameObject TimeWarningWindow; //Field offset: 0xA0
	public GameObject lockBackground; //Field offset: 0xA8
	public GameObject changeUsername; //Field offset: 0xB0
	public GameObject RestoreDataPage; //Field offset: 0xB8
	public GameObject LoadingWindow; //Field offset: 0xC0
	public GameObject loadingObject; //Field offset: 0xC8
	public GameObject freeUpgradeWindow; //Field offset: 0xD0
	public GameObject profileGallery; //Field offset: 0xD8
	public GameObject flagGallery; //Field offset: 0xE0
	public GameObject userInfoWindow; //Field offset: 0xE8
	public GameObject playServiceWindow; //Field offset: 0xF0
	public GameObject GameCenterObject; //Field offset: 0xF8
	public GameObject unlockTourItemWindow; //Field offset: 0x100
	public GameObject forceUpdateWindow; //Field offset: 0x108
	public GameObject rateUsWindow; //Field offset: 0x110
	public GameObject restoreAccount; //Field offset: 0x118
	public GameObject eventRewardWindow; //Field offset: 0x120
	public GameObject exitWindow; //Field offset: 0x128
	public GameObject freeDeliveryWindow; //Field offset: 0x130
	public GameObject bigSaleWindow; //Field offset: 0x138
	public GameObject bigSaleTitle; //Field offset: 0x140
	public GameObject bigSaleExit; //Field offset: 0x148
	public GameObject nextVersionWindow; //Field offset: 0x150
	public GameObject loginWarningWindow; //Field offset: 0x158
	public GameObject forceMainSceneWindow; //Field offset: 0x160
	public GameObject dailyRewardsWindow; //Field offset: 0x168
	public GameObject dailyRewardsIcon; //Field offset: 0x170
	public GameObject mediationTestButton; //Field offset: 0x178
	public GameObject showUnityAdsButton; //Field offset: 0x180
	public Transform comlateParent; //Field offset: 0x188
	public Transform halfParent; //Field offset: 0x190
	public Transform tutorialParent; //Field offset: 0x198
	public GameObject LimitedTimeOfferObject; //Field offset: 0x1A0
	public GameObject carExhibitionPage; //Field offset: 0x1A8
	public GameObject installFirstCrossObject; //Field offset: 0x1B0
	public GameObject installSecondCrossObject; //Field offset: 0x1B8
	public GameObject rewardBoxPage; //Field offset: 0x1C0
	public GameObject rewardBoxMessage; //Field offset: 0x1C8
	public GameObject rewardBoxTitle; //Field offset: 0x1D0
	public GameObject rewardBoxExit; //Field offset: 0x1D8
	[SerializeField]
	public string legacyData; //Field offset: 0x1E0
	[SerializeField]
	public Sprite[] topButtonTour; //Field offset: 0x1E8
	public Image mainLeaderBoard; //Field offset: 0x1F0
	public Image legacyLeaderBoard; //Field offset: 0x1F8
	public Image MyRankLeaderBoard; //Field offset: 0x200
	public GameObject nakamaButton; //Field offset: 0x208
	public GameObject legacyButton; //Field offset: 0x210
	public GameObject MyRankButton; //Field offset: 0x218
	public GameObject MyRankButtonChild; //Field offset: 0x220
	public GameObject blackPage; //Field offset: 0x228
	public bool optionalUpdateOpenedOnce; //Field offset: 0x230
	private int updateGameInfoCounter; //Field offset: 0x234
	private bool recursiveCall; //Field offset: 0x238
	public bool byOtherPage; //Field offset: 0x239
	public bool openWindow; //Field offset: 0x23A
	public bool setOfflineAfterDaily; //Field offset: 0x23B
	public bool playAnimationReward; //Field offset: 0x23C
	public bool showRank; //Field offset: 0x23D
	private bool waitingForPurchaseResult; //Field offset: 0x23E
	private bool checkerForLoadingStarted; //Field offset: 0x23F
	private float purchaseLoadingTimer; //Field offset: 0x240
	private bool checkLeaderboardResult; //Field offset: 0x244
	private string nextVersoinNote; //Field offset: 0x248
	private string nextVersionBtnText; //Field offset: 0x250
	private string nextVersionTitleText; //Field offset: 0x258
	private string loginWarningNote; //Field offset: 0x260
	private string loginWarningBtnText; //Field offset: 0x268
	private string loginWarningTitleText; //Field offset: 0x270
	private string forceMainSceneNote; //Field offset: 0x278
	private string forceMainSceneBtnText; //Field offset: 0x280
	private string forceMainSceneTitleText; //Field offset: 0x288
	private float updateGameDateTime; //Field offset: 0x290
	private float updateGameInfoPeriod; //Field offset: 0x294
	private float updateEventDataTime; //Field offset: 0x298
	private float updateEventDataPeriod; //Field offset: 0x29C
	public Text nextVersionTitleTextBox; //Field offset: 0x2A0
	public Text nextVersionBtnTextBox; //Field offset: 0x2A8
	public Text nextVersionNoteTextBox; //Field offset: 0x2B0
	public Text loginWarningTitleTextBox; //Field offset: 0x2B8
	public Text loginWarningBtnTextBox; //Field offset: 0x2C0
	public Text loginWarningNoteTextBox; //Field offset: 0x2C8
	public Text forceMainSceneTitleTextBox; //Field offset: 0x2D0
	public Text forceMainSceneBtnTextBox; //Field offset: 0x2D8
	public Text forceMainSceneNoteTextBox; //Field offset: 0x2E0
	public GameObject myRankObject; //Field offset: 0x2E8
	public List<Int32> ranks; //Field offset: 0x2F0
	public List<Int32> scores; //Field offset: 0x2F8
	public List<Int32> subScores; //Field offset: 0x300
	public List<String> names; //Field offset: 0x308
	public List<Int32> ranksMyRank; //Field offset: 0x310
	public List<Int32> scoresMyRank; //Field offset: 0x318
	public List<Int32> subScoresMyRank; //Field offset: 0x320
	public List<String> namesMyRank; //Field offset: 0x328
	public int _ourRank; //Field offset: 0x330
	public NakamaController nakamaServer; //Field offset: 0x338
	private Color32 activeColor; //Field offset: 0x340
	private Color32 deactiveColor; //Field offset: 0x344
	private UserInfoLegacy[] gift; //Field offset: 0x348
	private Vector2 leaderboardScrollViewTop; //Field offset: 0x350
	private int lastFreeCarDiamondShop; //Field offset: 0x358
	private int firstTimeSaved; //Field offset: 0x35C
	private int firstTimeSavedMyRank; //Field offset: 0x360
	private int legacyRanks; //Field offset: 0x364
	private bool legacyFilled; //Field offset: 0x368
	private UserInfoLegacy[] holdMe; //Field offset: 0x370
	private bool firstTimeCheckedRanksForGivenTime; //Field offset: 0x378
	private float retryTimeLB; //Field offset: 0x37C
	private bool _breakMethod; //Field offset: 0x380
	public GameObject upRankIcon; //Field offset: 0x388
	private bool firstTimeCheckedCheckRanksForGivenTime; //Field offset: 0x390
	private Action myAction; //Field offset: 0x398
	private float lastLoadMyRank; //Field offset: 0x3A0
	private float coolDownMyRank; //Field offset: 0x3A4
	public bool isYouCoolDown; //Field offset: 0x3A8
	public float cd; //Field offset: 0x3AC

	public HudEvenetHandler() { }

	[CompilerGenerated]
	private void <SignInGameCenterInLoginWarning>b__243_0(bool _callback) { }

	public void ActivateButtons(string wichGroup) { }

	private void Awake() { }

	[AsyncStateMachine(typeof(<CheckRanksForGivenTime>d__160))]
	private void CheckRanksForGivenTime() { }

	public void CloseAllWindows() { }

	public void CloseBigSaleWindow() { }

	public void CloseBoostWindow() { }

	public void CloseCarExhibition() { }

	public void CloseChangeUsernameWindow() { }

	public void CloseCurrencyExchange(bool sound) { }

	public void CloseDailyRewardsWindow() { }

	public void CloseDiamondShop(bool sound) { }

	public void CloseEventRewardWindow() { }

	public void CloseExitWindow() { }

	public void CloseFirstCrossPage() { }

	public void CloseFlagGallery() { }

	public void CloseForceMainSceneWindow() { }

	public void CloseForceUpdateWindow() { }

	public void CloseFreeDeliveryWindow() { }

	public void CloseFreeUpgradeWindow() { }

	public void CloseGameCenterService() { }

	public void CloseLevelUpPage() { }

	public void CloseLimitedOfferPage() { }

	public void CloseLoadingAnimation() { }

	public void CloseLoadingPage() { }

	public void CloseLoginWarningWindow() { }

	public void CloseLuckySpin() { }

	public void CloseMemberWindow() { }

	public void CloseNewLimitedTimeOffer() { }

	public void CloseNextVersionWindow() { }

	public void CloseOfflieEarning(double prize, bool particleState) { }

	public void ClosePlayService() { }

	public void CloseProfileGallery() { }

	public void CloseQuestWindow(bool FromExitIcon) { }

	public void CloseRateUsWindow() { }

	public void CloseRestoreAccount() { }

	public void CloseRestoreDataPage() { }

	public void CloseRewardBoxPage() { }

	public void CloseSecondCrossPage() { }

	public void CloseShop(bool sound) { }

	public void CloseSpeedXTwo() { }

	public void CloseTimeWarningWindow() { }

	public void CloseTournamentWindow() { }

	public void CloseUfoWindow() { }

	public void CloseUnlockCarPage() { }

	public void CloseUnlockTourItemPage() { }

	public void CloseUserInfoWindow() { }

	[IteratorStateMachine(typeof(<CountDowntimeInSeconds>d__162))]
	private IEnumerator CountDowntimeInSeconds() { }

	[IteratorStateMachine(typeof(<CountDownWithAction>d__163))]
	private IEnumerator CountDownWithAction(float variable, Action<Boolean> _callback) { }

	public bool IsUiDeactive() { }

	public void LockUiGame() { }

	[IteratorStateMachine(typeof(<OfflineEarningParticle>d__132))]
	private IEnumerator OfflineEarningParticle(double prize, bool particleState) { }

	public void OpenBigSaleWindow() { }

	public void OpenBoostWindow() { }

	public void OpenCarExhibition() { }

	public void OpenChangeUsernameWindow() { }

	public void OpenCurrencyExchange() { }

	public void OpenDailyRewardsWindow() { }

	public void OpenDiamondShop(bool byOther) { }

	[IteratorStateMachine(typeof(<OpenEventRewardWindow>d__206))]
	public IEnumerator OpenEventRewardWindow() { }

	public void OpenExitWindow() { }

	public void OpenFirstCrossPage() { }

	public void OpenFlagGallery() { }

	public void OpenForceMainSceneWindow() { }

	public void OpenForceUpdateWindow() { }

	public void OpenFreeDeliveryWindow() { }

	public void OpenFreeUpgradeWindow() { }

	public void OpenGameCenter() { }

	public void OpenLevelUpPage(int level) { }

	public void OpenLoadingAnimation() { }

	public void OpenLoadingPage(bool goingToPurchase = false) { }

	public void OpenLoginWarningWindow() { }

	public void OpenLuckySpin() { }

	public void OpenMemberWindow() { }

	public void OpenNextVersionWindow() { }

	public void OpenOtherShop() { }

	public void OpenPlayService() { }

	public void OpenProfileGallery() { }

	public void OpenQuestWindow() { }

	public void OpenRankWindowInCareer() { }

	public void OpenRateUsWindow() { }

	public void OpenRestoreAccount() { }

	public void OpenRestoreDataPage() { }

	public void OpenRewardBoxPage() { }

	public void OpenSecondCrossPage() { }

	public void OpenShop() { }

	public void OpenSpeedXTwo() { }

	public void OpenTimeWarningWindow() { }

	[AsyncStateMachine(typeof(<OpenTournamentWindow>d__172))]
	public void OpenTournamentWindow(bool fromUI = false) { }

	public void OpenUfoWindow() { }

	public void OpenUnlockCarPage(int _firstCarIndex) { }

	public void OpenUnlockTourItemPage() { }

	public void OpenUserInfoWindow() { }

	private void ResetCheckerVariables() { }

	public void RetryLeaderboard() { }

	public void SelectButton(GameObject gameObject, int targetSprite) { }

	public void SendUpdateGameInfo(int turn) { }

	[IteratorStateMachine(typeof(<SendUpdateGameInfoCoroutine>d__244))]
	public IEnumerator SendUpdateGameInfoCoroutine(int turn) { }

	private void SetCheckerVariables() { }

	public void SetWindowState(bool state) { }

	public void ShowMediationTest() { }

	[AsyncStateMachine(typeof(<ShowMyRank>d__166))]
	public void ShowMyRank(bool forceShow = false) { }

	[AsyncStateMachine(typeof(<ShowRanks>d__168))]
	public void ShowRanks() { }

	public void ShowRanksLegacy(string wichGroup) { }

	public void SignInGameCenterInLoginWarning() { }

	private void Start() { }

	[IteratorStateMachine(typeof(<StartCheckLeaderboard>d__120))]
	private IEnumerator StartCheckLeaderboard() { }

	public void TryLoadOfflineLB() { }

	public void TryLoadOfflineLBMyRank() { }

	public void UnlockUiGame() { }

	public void UnselectButton(GameObject gameObject, int targetSprite) { }

	private void Update() { }

}


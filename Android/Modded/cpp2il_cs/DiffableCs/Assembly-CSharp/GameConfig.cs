//Type is in global namespace

public class GameConfig : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <LoadConfigFromServer>d__30 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public GameConfig <>4__this; //Field offset: 0x20
		private float <ttime>5__2; //Field offset: 0x28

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
		public <LoadConfigFromServer>d__30(int <>1__state) { }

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

	public static GameConfig Ins; //Field offset: 0x0
	public static bool GameConfigStartupHandled; //Field offset: 0x8
	public bool configFlag; //Field offset: 0x20
	public bool newEventScene; //Field offset: 0x21
	public int offlineEarningCoinOrVideo; //Field offset: 0x24
	public bool membershipBeforeOfflineEarning; //Field offset: 0x28
	public bool bigOffer; //Field offset: 0x29
	public int bigSaleTime; //Field offset: 0x2C
	public int videoInShopTime; //Field offset: 0x30
	public int notificationFireTime; //Field offset: 0x34
	public int bonusOffer; //Field offset: 0x38
	public int offlineEarningBtnType; //Field offset: 0x3C
	public string offlineEarningBtnMessage; //Field offset: 0x40
	public bool localCustomNotification; //Field offset: 0x48
	public List<String> localNotificationText; //Field offset: 0x50
	public List<String> localNotificationColor; //Field offset: 0x58
	public string localNotificationImage; //Field offset: 0x60
	public bool isActiveDiamondButtonLuckySpine; //Field offset: 0x68
	public bool rewardBoxIsActive; //Field offset: 0x69
	public bool rewardBoxIsRnd; //Field offset: 0x6A
	public int rewardBoxInterval; //Field offset: 0x6C
	public int rewardBoxStartLevel; //Field offset: 0x70
	public bool isGetCarbuttonByGem; //Field offset: 0x74
	public bool isBigSaleByGem; //Field offset: 0x75
	public bool interstitialBanner; //Field offset: 0x76
	public bool midInterstitialBanner; //Field offset: 0x77
	private int forceReward; //Field offset: 0x78

	public GameConfig() { }

	private void Awake() { }

	public void ConfigVariable(int offlineEarningState, bool memberShipWindowState, bool bigOfferWindowStatus, int bigSaleTime, int videoInShopTime, int notificationTime, int bonusOffer, int offlineBtnType, string offlineBtnMessage, bool configStatus, bool localNotification, List<String> localNotificationText, List<String> localNotificationColor, string localNotificationImage, bool rewardBoxIsActive, bool rewardBoxIsRnd, int rewardBoxInterval, int rewardBoxStartLevel, int isGetCarbuttonByGem, int isBigSaleByGem, int bannerMain, int bannerSub, int userHasBanner, int InterstitialAdState, int forceRewardValue, int midInterestitial) { }

	private void InitializBannerVariables() { }

	[IteratorStateMachine(typeof(<LoadConfigFromServer>d__30))]
	public IEnumerator LoadConfigFromServer() { }

	public void LoadConfigGame() { }

	public void SaveConfigGame() { }

	private void Start() { }

}


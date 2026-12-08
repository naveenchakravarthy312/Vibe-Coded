namespace IAP;

public class BannerManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <RequestBannerAfterSplash>d__42 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public BannerManager <>4__this; //Field offset: 0x20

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
		public <RequestBannerAfterSplash>d__42(int <>1__state) { }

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
	private sealed class <ResetParkingLots>d__49 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public BannerManager <>4__this; //Field offset: 0x20
		public bool hasBanner; //Field offset: 0x28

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
		public <ResetParkingLots>d__49(int <>1__state) { }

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

	public static BannerManager ins; //Field offset: 0x0
	public OptimizationResolution myOptRes; //Field offset: 0x20
	public Camera mainCamera; //Field offset: 0x28
	private bool bannerInMainPage; //Field offset: 0x30
	private bool bannerInSubPage; //Field offset: 0x31
	private bool bannerOfUser; //Field offset: 0x32
	private bool lastHasBanner; //Field offset: 0x33
	private bool firstSetParking; //Field offset: 0x34
	public GameObject layoutRect; //Field offset: 0x38
	public GameObject layoutCenter; //Field offset: 0x40
	public GameObject map; //Field offset: 0x48
	public GameObject raceAnimationParent; //Field offset: 0x50
	public GameObject limitedOffer; //Field offset: 0x58
	public GameObject shop; //Field offset: 0x60
	public GameObject luckyspin; //Field offset: 0x68
	public GameObject tournament; //Field offset: 0x70
	public GameObject currencyExchange1; //Field offset: 0x78
	public GameObject currencyExchange2; //Field offset: 0x80
	public GameObject currencyExchange3; //Field offset: 0x88
	public GameObject bigSale; //Field offset: 0x90
	public GameObject membership; //Field offset: 0x98
	public GameObject InstallBike; //Field offset: 0xA0
	public GameObject InstallBike2; //Field offset: 0xA8
	public GameObject oneTimeOffer; //Field offset: 0xB0
	public GameObject buttomButtons; //Field offset: 0xB8
	public GameObject limitedOfferPage; //Field offset: 0xC0
	public GameObject offlineEarningPage; //Field offset: 0xC8
	public GameObject dailyRewardPage; //Field offset: 0xD0
	public GameObject rateusPage; //Field offset: 0xD8
	public GameObject upPageSlider; //Field offset: 0xE0
	public GameObject centerOfGame; //Field offset: 0xE8
	public GameObject coinsPerSecond; //Field offset: 0xF0
	public GameObject statisticTextParent; //Field offset: 0xF8
	private bool tempTestBannerOn; //Field offset: 0x100
	private Vector3 startTemp; //Field offset: 0x104
	private Vector3 startTempBottom; //Field offset: 0x110
	private Vector3 startMapScale; //Field offset: 0x11C
	private Vector2 startLuckyPosition; //Field offset: 0x128
	private Vector3 startCenterOfGamePosition; //Field offset: 0x130
	private bool isInitialized; //Field offset: 0x13C

	public BannerManager() { }

	private void AdaptUIOnBannerLoad(bool hasBanner) { }

	private void Awake() { }

	public void CheckForBanner(bool isItSubPage, bool destroyBanner = false) { }

	public void DestroyBannerAfterPurchase() { }

	private bool IsOldIphone() { }

	[IteratorStateMachine(typeof(<RequestBannerAfterSplash>d__42))]
	private IEnumerator RequestBannerAfterSplash() { }

	[IteratorStateMachine(typeof(<ResetParkingLots>d__49))]
	private IEnumerator ResetParkingLots(bool hasBanner) { }

	private void SetExceptionPagesBottom(float y) { }

	private void SetFlags() { }

	private void SetMainScreenObjects(bool hasBanner) { }

	private void SetPositionBannerOn(float coinSLiderOffset, float centerOffset, float bottomButtonsOffset) { }

	private void Start() { }

}


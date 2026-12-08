//Type is in global namespace

public class OfflineEarningManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <VideoButtonCheck>d__20 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public OfflineEarningManager <>4__this; //Field offset: 0x20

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
		public <VideoButtonCheck>d__20(int <>1__state) { }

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

	public static OfflineEarningManager ins; //Field offset: 0x0
	public Text adsButtenText; //Field offset: 0x20
	public Text ratioText; //Field offset: 0x28
	public Text offlineEarning; //Field offset: 0x30
	public Text IncrementPercentage; //Field offset: 0x38
	public Text OfferDescription; //Field offset: 0x40
	public Text description; //Field offset: 0x48
	public Text sliderTime1; //Field offset: 0x50
	public Text sliderTime2; //Field offset: 0x58
	public Slider slider; //Field offset: 0x60
	public int ratioAds; //Field offset: 0x68
	public double prize; //Field offset: 0x70
	public bool activeParticle; //Field offset: 0x78
	public GameObject membershipBUtton; //Field offset: 0x80
	public GameObject diamondShopButton; //Field offset: 0x88
	public GameObject adsCheck; //Field offset: 0x90
	public Button adsButton; //Field offset: 0x98

	public OfflineEarningManager() { }

	[CompilerGenerated]
	private void <AdsButton>b__26_0(bool callBack) { }

	public void AdsButton() { }

	private void Awake() { }

	public void CloseButton() { }

	public void GiveReward() { }

	private void OnApplicationPause(bool pauseStatus) { }

	private void OnEnable() { }

	public void OpenDiamondShopButton() { }

	public void OpenMemberShipButton() { }

	public void SetOfferButton(int state, string desc) { }

	public void SetOfflineEarningText() { }

	public void SetOfflineErarningPrize(double offlinePrize, bool particleState, int absenceTime) { }

	public void SetSlider(int absence) { }

	[IteratorStateMachine(typeof(<VideoButtonCheck>d__20))]
	private IEnumerator VideoButtonCheck() { }

}


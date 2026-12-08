namespace Notification;

public class OneTimeNotificationManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass32_0
	{
		public bool internetConnection; //Field offset: 0x10

		public <>c__DisplayClass32_0() { }

		internal void <Initialize>b__0(bool connection) { }

	}

	[CompilerGenerated]
	private sealed class <CheckOneTimePeriodicly>d__34 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public OneTimeNotificationManager <>4__this; //Field offset: 0x20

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
		public <CheckOneTimePeriodicly>d__34(int <>1__state) { }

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
	private sealed class <CreateFromCallback>d__33 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public OneTimeNotificationManager <>4__this; //Field offset: 0x20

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
		public <CreateFromCallback>d__33(int <>1__state) { }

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
	private sealed class <Initialize>d__32 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		private <>c__DisplayClass32_0 <>8__1; //Field offset: 0x20
		public OneTimeNotificationManager <>4__this; //Field offset: 0x28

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
		public <Initialize>d__32(int <>1__state) { }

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

	public static OneTimeNotificationManager ins; //Field offset: 0x0
	public GameObject oneTimeOfferObject; //Field offset: 0x20
	public GameObject oneTimeOfferObjectEvent; //Field offset: 0x28
	public GameObject prizePrefab; //Field offset: 0x30
	public GameObject prizePrefabEvent; //Field offset: 0x38
	public GameObject offlineEarningObject; //Field offset: 0x40
	public GameObject dailyRewardObject; //Field offset: 0x48
	public GameObject congratAnimationObject; //Field offset: 0x50
	public GameObject tutorialCanvasObject; //Field offset: 0x58
	public GameObject warningMessage; //Field offset: 0x60
	public GameObject warningMessageEvent; //Field offset: 0x68
	public Transform parentOfPrizes; //Field offset: 0x70
	public Transform parentOfPrizesEvent; //Field offset: 0x78
	public OneTimeOfferResult oneTimeOfferResult; //Field offset: 0x80
	public Sprite[] prizesSprites; //Field offset: 0x88
	public String[] prizesDescription; //Field offset: 0x90
	public Text diamondCount; //Field offset: 0x98
	public Text diamondCountEvent; //Field offset: 0xA0
	public Text discountPercent; //Field offset: 0xA8
	public Text discountPercentEvent; //Field offset: 0xB0
	public Text discountPrice; //Field offset: 0xB8
	public Text discountPriceEvent; //Field offset: 0xC0
	public Text oldPrice; //Field offset: 0xC8
	public Text oldPriceEvent; //Field offset: 0xD0
	public Button buyOneTimeOffer; //Field offset: 0xD8
	public Button buyOneTimeOfferEvent; //Field offset: 0xE0
	public double originalPrice; //Field offset: 0xE8
	public bool resultLoaded; //Field offset: 0xF0
	public bool resultHandled; //Field offset: 0xF1

	public OneTimeNotificationManager() { }

	[CompilerGenerated]
	private void <LoadData>b__31_0(OneTimeOfferUtilities callback) { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<CheckOneTimePeriodicly>d__34))]
	private IEnumerator CheckOneTimePeriodicly() { }

	public void CloseWarningMsg() { }

	public void CloseWindow() { }

	[IteratorStateMachine(typeof(<CreateFromCallback>d__33))]
	private IEnumerator CreateFromCallback() { }

	public void GiveOneTimeOfferPrize() { }

	[IteratorStateMachine(typeof(<Initialize>d__32))]
	public IEnumerator Initialize() { }

	public void LoadData() { }

	public void OnClickedBuy() { }

	public void OpenWarningMsg() { }

	private void Start() { }

}


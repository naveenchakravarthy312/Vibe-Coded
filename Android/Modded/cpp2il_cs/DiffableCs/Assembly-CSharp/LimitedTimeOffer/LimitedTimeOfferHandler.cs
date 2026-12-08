namespace LimitedTimeOffer;

public class LimitedTimeOfferHandler : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <Initializing>d__44 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public LimitedTimeOfferHandler <>4__this; //Field offset: 0x20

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
		public <Initializing>d__44(int <>1__state) { }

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
	private sealed class <NoThanksShow>d__42 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public LimitedTimeOfferHandler <>4__this; //Field offset: 0x20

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
		public <NoThanksShow>d__42(int <>1__state) { }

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

	public static LimitedTimeOfferHandler ins; //Field offset: 0x0
	public GameObject newoldPrice; //Field offset: 0x20
	public GameObject newoldPriceEvent; //Field offset: 0x28
	public GameObject newnewPrice; //Field offset: 0x30
	public GameObject newnewPriceEvent; //Field offset: 0x38
	public GameObject newredLine; //Field offset: 0x40
	public GameObject newredLineEvent; //Field offset: 0x48
	public GameObject newbadge; //Field offset: 0x50
	public GameObject newDiscount; //Field offset: 0x58
	public GameObject oldPrice; //Field offset: 0x60
	public GameObject oldPriceEvent; //Field offset: 0x68
	public GameObject newPrice; //Field offset: 0x70
	public GameObject newPriceEvent; //Field offset: 0x78
	public GameObject redLine; //Field offset: 0x80
	public GameObject redLineEvent; //Field offset: 0x88
	public GameObject badge; //Field offset: 0x90
	public GameObject _Discount; //Field offset: 0x98
	public GameObject netProblemPageGo; //Field offset: 0xA0
	public GameObject limitedTimeOffer; //Field offset: 0xA8
	public GameObject limitedTimeOffer2; //Field offset: 0xB0
	public int limitedStartLevel; //Field offset: 0xB8
	public GameObject noThanksLimitedTimeOffer; //Field offset: 0xC0
	public LimitedOfferResult limitedOfferResult; //Field offset: 0xC8
	public float progressPercent; //Field offset: 0xD0
	public bool checkCarLevelUp; //Field offset: 0xD4
	public bool timerActivatorStatus; //Field offset: 0xD5
	private bool resultLoaded; //Field offset: 0xD6
	public bool checkPercentage; //Field offset: 0xD7
	public bool countDownState; //Field offset: 0xD8
	public float countDown; //Field offset: 0xDC
	private int lastFreeCarDiamondShop; //Field offset: 0xE0
	public GameObject planeIcon; //Field offset: 0xE8

	public LimitedTimeOfferHandler() { }

	[CompilerGenerated]
	private void <LoadData2>b__45_0(LimitedTimeOfferUtilities callback) { }

	private void Awake() { }

	public void CheckForOffer() { }

	public void CountDown() { }

	public void GiveLimitedTimeOfferPrize() { }

	[IteratorStateMachine(typeof(<Initializing>d__44))]
	private IEnumerator Initializing() { }

	private void LimitedObjectsCheck() { }

	public void LoadData() { }

	public void LoadData2() { }

	[IteratorStateMachine(typeof(<NoThanksShow>d__42))]
	private IEnumerator NoThanksShow() { }

	public void ResetValuesForCheck() { }

	private void SpecialObjectsCheck() { }

	private void Start() { }

	private void TurnoffEvent() { }

	private void TurnOffNewEvent() { }

	private void TurnOnEvent() { }

	private void TurnOnNewEvent() { }

	private void Update() { }

}


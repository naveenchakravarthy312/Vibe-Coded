//Type is in global namespace

public class TourElementHandler : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static UnityAction <>9__24_0; //Field offset: 0x8
		public static UnityAction <>9__24_1; //Field offset: 0x10
		public static UnityAction <>9__24_2; //Field offset: 0x18
		public static UnityAction <>9__24_3; //Field offset: 0x20
		public static UnityAction <>9__24_4; //Field offset: 0x28
		public static UnityAction <>9__24_5; //Field offset: 0x30
		public static UnityAction <>9__24_6; //Field offset: 0x38
		public static UnityAction <>9__24_7; //Field offset: 0x40
		public static UnityAction <>9__24_8; //Field offset: 0x48
		public static UnityAction <>9__24_9; //Field offset: 0x50
		public static UnityAction <>9__24_10; //Field offset: 0x58
		public static UnityAction <>9__24_11; //Field offset: 0x60
		public static UnityAction <>9__24_12; //Field offset: 0x68
		public static UnityAction <>9__24_13; //Field offset: 0x70
		public static UnityAction <>9__24_14; //Field offset: 0x78
		public static UnityAction <>9__24_15; //Field offset: 0x80
		public static UnityAction <>9__24_16; //Field offset: 0x88
		public static UnityAction <>9__24_17; //Field offset: 0x90
		public static UnityAction <>9__25_0; //Field offset: 0x98

		private static <>c() { }

		public <>c() { }

		internal void <HandleDailyTutorial>b__25_0() { }

		internal void <SetUiHandler>b__24_0() { }

		internal void <SetUiHandler>b__24_1() { }

		internal void <SetUiHandler>b__24_10() { }

		internal void <SetUiHandler>b__24_11() { }

		internal void <SetUiHandler>b__24_12() { }

		internal void <SetUiHandler>b__24_13() { }

		internal void <SetUiHandler>b__24_14() { }

		internal void <SetUiHandler>b__24_15() { }

		internal void <SetUiHandler>b__24_16() { }

		internal void <SetUiHandler>b__24_17() { }

		internal void <SetUiHandler>b__24_2() { }

		internal void <SetUiHandler>b__24_3() { }

		internal void <SetUiHandler>b__24_4() { }

		internal void <SetUiHandler>b__24_5() { }

		internal void <SetUiHandler>b__24_6() { }

		internal void <SetUiHandler>b__24_7() { }

		internal void <SetUiHandler>b__24_8() { }

		internal void <SetUiHandler>b__24_9() { }

	}

	[CompilerGenerated]
	private sealed class <HandleDailyTutorial>d__25 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public TourElementHandler <>4__this; //Field offset: 0x20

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
		public <HandleDailyTutorial>d__25(int <>1__state) { }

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
	private sealed class <HelliTutorial>d__27 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public TourElementHandler <>4__this; //Field offset: 0x20
		private UfoController <heli>5__2; //Field offset: 0x28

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
		public <HelliTutorial>d__27(int <>1__state) { }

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

	public static TourElementHandler ins; //Field offset: 0x0
	public RectTransform handObject; //Field offset: 0x20
	public GameObject driverPack; //Field offset: 0x28
	public GameObject blocker; //Field offset: 0x30
	public Jun_TweenRuntime handTween; //Field offset: 0x38
	public Jun_TweenRuntime pointerTween; //Field offset: 0x40
	public Jun_TweenRuntime darkTween; //Field offset: 0x48
	public GameObject darkPanel; //Field offset: 0x50
	public Animator animator; //Field offset: 0x58
	public Button buttonHandler; //Field offset: 0x60
	public Text infoText; //Field offset: 0x68
	public GameObject[] justinFigures; //Field offset: 0x70
	public Text justinText; //Field offset: 0x78
	public Animator justinAnimator; //Field offset: 0x80
	private Vector3 temp_1; //Field offset: 0x88
	private Vector3 temp_2; //Field offset: 0x94
	private bool unlockedItemState; //Field offset: 0xA0
	private bool justinApears; //Field offset: 0xA1
	private int tutorialId; //Field offset: 0xA4

	public TourElementHandler() { }

	[CompilerGenerated]
	private void <SetObjHandler>b__26_0(bool callBack) { }

	[CompilerGenerated]
	private void <SetObjHandler>b__26_1(bool callBack) { }

	private void Awake() { }

	public void ButtonHandler() { }

	public void ClickEventerWindow() { }

	public void DeactiveHand() { }

	public void DeactiveTutorial(bool isDelay) { }

	public bool GetUnlockedItemState() { }

	[IteratorStateMachine(typeof(<HandleDailyTutorial>d__25))]
	private IEnumerator HandleDailyTutorial() { }

	[IteratorStateMachine(typeof(<HelliTutorial>d__27))]
	public IEnumerator HelliTutorial() { }

	public void ResetTutorialMode() { }

	public void SetDarkPanel(Vector3 zoom, Vector3 position, bool globalPosition = false) { }

	public void SetDriverInfo(string dec, int id) { }

	public void SetHandPosition(int parkingSlot_1, int parkingSlot_2, bool isMerge) { }

	public void SetHandState(bool mode, Vector3 center, Vector3 from, Vector3 to, bool globalPosition = false) { }

	public void SetIdleHand() { }

	public void SetJustinInfo(string dec, int id, int characterPosition) { }

	public void SetObjHandler(int id) { }

	public void SetUiHandler(int id) { }

	public void SetUnlockedItemHandler(int id) { }

	public void SetUnlockedItemState(bool state) { }

}


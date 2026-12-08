//Type is in global namespace

public class EventGameManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <CheckingEveryFewMinutes>d__33 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public EventGameManager <>4__this; //Field offset: 0x20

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
		public <CheckingEveryFewMinutes>d__33(int <>1__state) { }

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
	private sealed class <EventTimer>d__32 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public bool firstTime; //Field offset: 0x20
		public EventGameManager <>4__this; //Field offset: 0x28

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
		public <EventTimer>d__32(int <>1__state) { }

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
	private sealed class <ShowEventIconAfterTutorial>d__28 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public EventGameManager <>4__this; //Field offset: 0x20
		private Int32[] <tutoLimits>5__2; //Field offset: 0x28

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
		public <ShowEventIconAfterTutorial>d__28(int <>1__state) { }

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
	private sealed class <UpdateDataEveryFewMinutes>d__34 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public EventGameManager <>4__this; //Field offset: 0x20
		public int time; //Field offset: 0x28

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
		public <UpdateDataEveryFewMinutes>d__34(int <>1__state) { }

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

	public static EventGameManager ins; //Field offset: 0x0
	public const int lockedRemainFontSize = 75; //Field offset: 0x0
	public const int normalRemainFontSize = 66; //Field offset: 0x0
	private static STRUCT_timeElement remainingTime; //Field offset: 0x8
	public GameObject eventIcon; //Field offset: 0x20
	public Text remainingTimeText; //Field offset: 0x28
	public Text loadingText; //Field offset: 0x30
	public bool newEventId; //Field offset: 0x38
	private bool state; //Field offset: 0x39
	private bool isTimeRunning; //Field offset: 0x3A
	[SerializeField]
	private string id; //Field offset: 0x40
	private string eventName; //Field offset: 0x48
	private double expiredTime; //Field offset: 0x50
	[SerializeField]
	private int checkingTimeEvent; //Field offset: 0x58
	private int updateEventDataTime; //Field offset: 0x5C
	private int reward; //Field offset: 0x60
	private string rewardedEventId; //Field offset: 0x68
	public EventModel eventData; //Field offset: 0x70
	private int unlockLevel; //Field offset: 0x78

	public EventGameManager() { }

	[CompilerGenerated]
	private void <CheckExistEvent>b__24_0(EventModel _callback) { }

	[CompilerGenerated]
	private void <ConfirmButton>b__37_0(bool _callback) { }

	[CompilerGenerated]
	private void <GetResultOfEvent>b__29_0(Dictionary<String, String> _callback) { }

	public void ActivateDisabledEventIcon() { }

	private void Awake() { }

	public void CheckExistEvent() { }

	[IteratorStateMachine(typeof(<CheckingEveryFewMinutes>d__33))]
	public IEnumerator CheckingEveryFewMinutes() { }

	public void CheckLevelAndStartLoadingEvent(bool fromOffline = false) { }

	public void CheckOfflineExistEvent() { }

	public void ConfirmButton() { }

	public void DeleteEventPres() { }

	[IteratorStateMachine(typeof(<EventTimer>d__32))]
	private IEnumerator EventTimer(bool firstTime = false) { }

	public string GetEventId() { }

	public void GetResultOfEvent() { }

	public int GetUnlockLevel() { }

	public void HideEventIcon() { }

	public void LoadGameData() { }

	public void SaveGameData() { }

	public void SetState(bool newState) { }

	public void ShowEventIcon() { }

	[IteratorStateMachine(typeof(<ShowEventIconAfterTutorial>d__28))]
	public IEnumerator ShowEventIconAfterTutorial() { }

	public void ShowEventIconAndTimer() { }

	private void Start() { }

	public void TimeRunningOutEvent(ENUM_raceType raceType) { }

	[IteratorStateMachine(typeof(<UpdateDataEveryFewMinutes>d__34))]
	public IEnumerator UpdateDataEveryFewMinutes(int time) { }

}


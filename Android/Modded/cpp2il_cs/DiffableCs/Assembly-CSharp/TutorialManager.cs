//Type is in global namespace

public class TutorialManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <SetTutorialWindow>d__23 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public TutorialManager <>4__this; //Field offset: 0x20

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
		public <SetTutorialWindow>d__23(int <>1__state) { }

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
	private sealed class <StartTutorial>d__21 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public TutorialManager <>4__this; //Field offset: 0x20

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
		public <StartTutorial>d__21(int <>1__state) { }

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
	private sealed class <TutorialLevelCheck>d__10 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public TutorialManager <>4__this; //Field offset: 0x20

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
		public <TutorialLevelCheck>d__10(int <>1__state) { }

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

	public static TutorialManager ins; //Field offset: 0x0
	public bool lockObject; //Field offset: 0x20
	public bool active; //Field offset: 0x21
	public GameObject bottomPanel; //Field offset: 0x28
	public GameObject skipButton; //Field offset: 0x30
	private STRUCT_tutorial currentTutorialState; //Field offset: 0x38
	private int tutorialMode; //Field offset: 0x60
	private Boolean[] fourItemsUnlocked; //Field offset: 0x68

	public TutorialManager() { }

	private void Awake() { }

	public void CheckBottomPanelActivity() { }

	public void DelegateEvent(bool isUI) { }

	public int GetCurrentTutorialGuideType() { }

	public int GetCurrentTutorialId() { }

	public bool GetItemState(int id) { }

	public void GetRewardAfterTourHandler() { }

	public Int32[] GetStartEndTutorialId() { }

	public void GoToNextTutorial() { }

	public void LoadTutorialState() { }

	public void ResetEventTutorialPlayerPrefs() { }

	public void SaveTutorialState() { }

	public void SetActiveStatus(bool status) { }

	public void SetBottomPanelActive(bool isActive) { }

	public void SetCurrentTutorial(int index) { }

	public void SetItemState(int id, bool state) { }

	public void SetLockObject(bool locked) { }

	public void SetTutorialMode(int id) { }

	[IteratorStateMachine(typeof(<SetTutorialWindow>d__23))]
	private IEnumerator SetTutorialWindow() { }

	public void ShouldShowTutorial(int level) { }

	public void SkipTutorialStep() { }

	private void Start() { }

	[IteratorStateMachine(typeof(<StartTutorial>d__21))]
	public IEnumerator StartTutorial() { }

	[IteratorStateMachine(typeof(<TutorialLevelCheck>d__10))]
	private IEnumerator TutorialLevelCheck() { }

}


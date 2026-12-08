//Type is in global namespace

public class UIPagePriorityManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <CheckingShowableLevelUpPage>d__10 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public UIPagePriorityManager <>4__this; //Field offset: 0x20
		public int newLevel; //Field offset: 0x28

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
		public <CheckingShowableLevelUpPage>d__10(int <>1__state) { }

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

	public static UIPagePriorityManager ins; //Field offset: 0x0
	private bool isLevelUp; //Field offset: 0x20
	private bool isUnlockedCar; //Field offset: 0x21

	public UIPagePriorityManager() { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<CheckingShowableLevelUpPage>d__10))]
	private IEnumerator CheckingShowableLevelUpPage(int newLevel) { }

	public bool GetLevelUpState() { }

	public bool GetUnlockPageState() { }

	public void SetDeactiveLevelUpState() { }

	public void SetDeactiveUnlockedPageState() { }

	public void ShowLevelUpPage(int level) { }

	public void ShowUnlockedPage(int carIndex) { }

}


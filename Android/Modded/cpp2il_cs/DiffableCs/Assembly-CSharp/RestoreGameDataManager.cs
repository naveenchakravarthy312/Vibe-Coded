//Type is in global namespace

public class RestoreGameDataManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action<Boolean> <>9__6_0; //Field offset: 0x8

		private static <>c() { }

		public <>c() { }

		internal void <OnRestoreButtonClick>b__6_0(bool _callback) { }

	}

	[CompilerGenerated]
	private sealed class <QuitGame>d__14 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18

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
		public <QuitGame>d__14(int <>1__state) { }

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

	public static RestoreGameDataManager ins; //Field offset: 0x0
	[HideInInspector]
	public static bool isRestoredGame; //Field offset: 0x8
	[HideInInspector]
	public bool isNotFirst; //Field offset: 0x20
	[HideInInspector]
	public bool isOpen; //Field offset: 0x21

	public RestoreGameDataManager() { }

	private void Awake() { }

	public void LoadGameData() { }

	public void LoadingPrefabDataToVar() { }

	public void LoadRestoredDataFlag() { }

	public void OnContinueButtonClick() { }

	public void OnRestoreButtonClick() { }

	public void OverrideDataButton() { }

	[IteratorStateMachine(typeof(<QuitGame>d__14))]
	private IEnumerator QuitGame() { }

	public void RestoreDataButton() { }

	public void RestoredDataFlag() { }

	public void SaveGameData() { }

}


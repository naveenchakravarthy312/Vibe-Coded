//Type is in global namespace

public class CarProgressManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <SetProgressBar>d__9 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public CarProgressManager <>4__this; //Field offset: 0x20
		public bool upgrade; //Field offset: 0x28
		private int <lastCarIndex>5__2; //Field offset: 0x2C
		private CarProgressGuiController <carProgressGuiController>5__3; //Field offset: 0x30
		private float <w>5__4; //Field offset: 0x38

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
		public <SetProgressBar>d__9(int <>1__state) { }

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

	public static CarProgressManager ins; //Field offset: 0x0
	public GameObject ProgressBar; //Field offset: 0x20
	private bool isProgressComplate; //Field offset: 0x28
	private bool inProcess; //Field offset: 0x29
	private bool isDeactive; //Field offset: 0x2A
	private float progressPercent; //Field offset: 0x2C

	public CarProgressManager() { }

	private void Awake() { }

	public void CheckProgressbarState() { }

	public float GetProgressPercent() { }

	public bool GetProgressPercentState() { }

	[IteratorStateMachine(typeof(<SetProgressBar>d__9))]
	public IEnumerator SetProgressBar(bool upgrade = false) { }

}


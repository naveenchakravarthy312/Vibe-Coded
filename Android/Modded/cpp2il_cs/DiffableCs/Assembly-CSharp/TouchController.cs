//Type is in global namespace

public class TouchController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <CheckTouchActivation>d__9 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public TouchController <>4__this; //Field offset: 0x20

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
		public <CheckTouchActivation>d__9(int <>1__state) { }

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

	public static TouchController ins; //Field offset: 0x0
	public Transform halfWindows; //Field offset: 0x20
	public Transform completeWindows; //Field offset: 0x28
	public Transform tutorialCanvas; //Field offset: 0x30
	public Transform handObject; //Field offset: 0x38
	public GameObject speed2XAnimation; //Field offset: 0x40

	public TouchController() { }

	public bool AllPagesDeactive() { }

	public void Awake() { }

	[IteratorStateMachine(typeof(<CheckTouchActivation>d__9))]
	private IEnumerator CheckTouchActivation() { }

	private void Start() { }

}


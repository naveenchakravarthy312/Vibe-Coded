//Type is in global namespace

public class NextPageCollider : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <WaitForSeconds>d__4 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public float seconds; //Field offset: 0x20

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
		public <WaitForSeconds>d__4(int <>1__state) { }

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

	private float timeStamp; //Field offset: 0x20
	private bool flagN; //Field offset: 0x24

	public NextPageCollider() { }

	private void OnTriggerEnter2D(Collider2D collision) { }

	private void Start() { }

	private void Update() { }

	[IteratorStateMachine(typeof(<WaitForSeconds>d__4))]
	public IEnumerator WaitForSeconds(float seconds) { }

}


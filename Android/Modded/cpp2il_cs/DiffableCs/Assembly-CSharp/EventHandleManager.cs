//Type is in global namespace

public class EventHandleManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <ActiveByDelay>d__5 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public float delayTime; //Field offset: 0x20
		public EventHandleManager <>4__this; //Field offset: 0x28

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
		public <ActiveByDelay>d__5(int <>1__state) { }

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

	public static EventHandleManager ins; //Field offset: 0x0
	public bool activeMouse; //Field offset: 0x20

	public EventHandleManager() { }

	[IteratorStateMachine(typeof(<ActiveByDelay>d__5))]
	public IEnumerator ActiveByDelay(float delayTime) { }

	public void ActiveMouse() { }

	private void Awake() { }

	public void InactiveMouse() { }

}


//Type is in global namespace

public class EventBundleManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <_Setevent>d__9 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public EventBundleManager <>4__this; //Field offset: 0x20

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
		public <_Setevent>d__9(int <>1__state) { }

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

	public static EventBundleManager ins; //Field offset: 0x0
	public bool IsInEvent; //Field offset: 0x20
	public GameObject[] AllObjects; //Field offset: 0x28
	public Text txtBooster; //Field offset: 0x30
	public GameManager gameMgr; //Field offset: 0x38
	public SpeedRewardRepository speedRewardRepo; //Field offset: 0x40
	public HudEvenetHandler hudEventHandler; //Field offset: 0x48

	[IteratorStateMachine(typeof(<_Setevent>d__9))]
	private IEnumerator _Setevent() { }

	public EventBundleManager() { }

	private void Awake() { }

	public void Setevent() { }

}


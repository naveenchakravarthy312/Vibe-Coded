//Type is in global namespace

public class CoinCounterHandler : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <AnimationTimer>d__12 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public CoinCounterHandler <>4__this; //Field offset: 0x20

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
		public <AnimationTimer>d__12(int <>1__state) { }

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
	private sealed class <CounterLooper>d__13 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public CoinCounterHandler <>4__this; //Field offset: 0x20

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
		public <CounterLooper>d__13(int <>1__state) { }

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

	public static CoinCounterHandler ins; //Field offset: 0x0
	public Text coinText; //Field offset: 0x20
	public double oldQuantity; //Field offset: 0x28
	public int oldQuantityUnit; //Field offset: 0x30
	public int newQuantityUnit; //Field offset: 0x34
	private float fireTime; //Field offset: 0x38
	private bool stopAnimation; //Field offset: 0x3C
	private bool counter; //Field offset: 0x3D
	public Animator anim; //Field offset: 0x40

	public CoinCounterHandler() { }

	[IteratorStateMachine(typeof(<AnimationTimer>d__12))]
	private IEnumerator AnimationTimer() { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<CounterLooper>d__13))]
	private IEnumerator CounterLooper() { }

	public void SetOldQuantity(double _quantity) { }

	public void ShowCoinCounter() { }

}


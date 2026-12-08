//Type is in global namespace

public class CollectCoins : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <MoverCoin>d__6 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public CollectCoins <>4__this; //Field offset: 0x20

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
		public <MoverCoin>d__6(int <>1__state) { }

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

	public float speed; //Field offset: 0x20
	private Vector3 destination; //Field offset: 0x24
	private RectTransform coinPos; //Field offset: 0x30
	private ENUM_coinParticleMode coinParticleMode; //Field offset: 0x38

	public CollectCoins() { }

	[IteratorStateMachine(typeof(<MoverCoin>d__6))]
	private IEnumerator MoverCoin() { }

	public void SetCoinDestination(ENUM_coinParticleMode enumCoinParticleMode) { }

	private void StartMover() { }

}


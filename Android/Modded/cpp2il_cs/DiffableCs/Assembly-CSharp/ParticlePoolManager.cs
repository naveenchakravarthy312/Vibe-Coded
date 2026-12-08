//Type is in global namespace

public class ParticlePoolManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <_ShowCoin>d__13 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public ParticlePoolManager <>4__this; //Field offset: 0x20
		public double CoinEarning; //Field offset: 0x28
		public Vector3 position; //Field offset: 0x30
		public float Time; //Field offset: 0x3C
		private int <index>5__2; //Field offset: 0x40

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
		public <_ShowCoin>d__13(int <>1__state) { }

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
	private sealed class <_ShowParticle>d__14 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public ParticlePoolManager <>4__this; //Field offset: 0x20
		private int <index>5__2; //Field offset: 0x28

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
		public <_ShowParticle>d__14(int <>1__state) { }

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

	public int PoolSize; //Field offset: 0x20
	public List<GameObject> PoolObjects; //Field offset: 0x28
	public Transform Parent; //Field offset: 0x30
	public GameObject refObject; //Field offset: 0x38
	public List<GameObject> PoolObjectsParticle; //Field offset: 0x40
	public GameObject refObjectParticle; //Field offset: 0x48
	private float particleDuration; //Field offset: 0x50
	private int _curIndex; //Field offset: 0x54
	private int _curIndexParticle; //Field offset: 0x58
	private bool IsCoinInit; //Field offset: 0x5C
	private bool IsParticleInit; //Field offset: 0x5D

	[IteratorStateMachine(typeof(<_ShowCoin>d__13))]
	private IEnumerator _ShowCoin(float Time, double CoinEarning, Vector3 position) { }

	[IteratorStateMachine(typeof(<_ShowParticle>d__14))]
	private IEnumerator _ShowParticle() { }

	public ParticlePoolManager() { }

	public void CreateCoinIndicator() { }

	public void CreateParticle() { }

	public void ExpandPool() { }

	public void ExpandPoolParticle() { }

	public void ShowCoinIndicator(float Time, double CoinEarning, Vector3 position) { }

	public void ShowCoinParticle() { }

}


//Type is in global namespace

public class ParticleLauncher : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <ColoredPaper>d__4 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public ParticleLauncher <>4__this; //Field offset: 0x20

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
		public <ColoredPaper>d__4(int <>1__state) { }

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

	public ParticleSystem particleLauncher; //Field offset: 0x20
	public Gradient particleColorGradient; //Field offset: 0x28
	public bool looping; //Field offset: 0x30

	public ParticleLauncher() { }

	[IteratorStateMachine(typeof(<ColoredPaper>d__4))]
	private IEnumerator ColoredPaper() { }

	private void OnEnable() { }

}


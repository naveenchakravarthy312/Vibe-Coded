//Type is in global namespace

public class CollectDiamonds : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <moveSingleDiamond>d__9 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public CollectDiamonds <>4__this; //Field offset: 0x20
		private Image[] <>7__wrap1; //Field offset: 0x28
		private int <>7__wrap2; //Field offset: 0x30
		private Image <item>5__4; //Field offset: 0x38
		private float <dist>5__5; //Field offset: 0x40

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
		public <moveSingleDiamond>d__9(int <>1__state) { }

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

	[SerializeField]
	private Image[] diamonds; //Field offset: 0x20
	public Transform target; //Field offset: 0x28
	public Vector2 targetPos; //Field offset: 0x30
	public float speed; //Field offset: 0x38
	private Animator thisAnimator; //Field offset: 0x40
	private bool isTopParticleRunning; //Field offset: 0x48
	private bool next; //Field offset: 0x49

	public CollectDiamonds() { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<moveSingleDiamond>d__9))]
	private IEnumerator moveSingleDiamond() { }

	private void Start() { }

}


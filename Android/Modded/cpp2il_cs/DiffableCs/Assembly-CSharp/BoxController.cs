//Type is in global namespace

public class BoxController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <IsPlayingAnimation>d__14 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public BoxController <>4__this; //Field offset: 0x20
		public Action<Boolean> callBack; //Field offset: 0x28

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
		public <IsPlayingAnimation>d__14(int <>1__state) { }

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

	public GameObject randomBox; //Field offset: 0x20
	public Animator _animator; //Field offset: 0x28
	private AudioSource audioSource; //Field offset: 0x30
	private bool isPlayAnimation; //Field offset: 0x38
	private bool isClickable; //Field offset: 0x39

	public BoxController() { }

	public void CancelAnim() { }

	public void CollisionParkingAnimation() { }

	public void DeactiveBox() { }

	public void DeactiveWhenBike() { }

	[IteratorStateMachine(typeof(<IsPlayingAnimation>d__14))]
	public IEnumerator IsPlayingAnimation(Action<Boolean> callBack) { }

	private void OnMouseDown() { }

	private void PlayAnimation() { }

	public void PlayAnimationFromTutorial() { }

	public void playSoundFx() { }

	private void Start() { }

}


//Type is in global namespace

public class CarProgressGuiController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <ParticleController>d__15 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public CarProgressGuiController <>4__this; //Field offset: 0x20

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
		public <ParticleController>d__15(int <>1__state) { }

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
	private sealed class <SetProgressBarText>d__16 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public float delay; //Field offset: 0x20
		public CarProgressGuiController <>4__this; //Field offset: 0x28
		public float progress; //Field offset: 0x30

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
		public <SetProgressBarText>d__16(int <>1__state) { }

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

	public Image lastCar; //Field offset: 0x20
	public Image nextCar; //Field offset: 0x28
	public Image sliderFill; //Field offset: 0x30
	public Slider carProgressBar; //Field offset: 0x38
	public Text progressText; //Field offset: 0x40
	public Text nextCarIndex; //Field offset: 0x48
	public GameObject shineParticle; //Field offset: 0x50
	public Animator progressbarAnim; //Field offset: 0x58
	public bool animationIsEnd; //Field offset: 0x60
	public GameObject PositionInParking; //Field offset: 0x68
	private float lastPersent; //Field offset: 0x70

	public CarProgressGuiController() { }

	public float CalculateProgressPercent(float progress) { }

	public bool GetAnimationTrigger() { }

	[IteratorStateMachine(typeof(<ParticleController>d__15))]
	public IEnumerator ParticleController() { }

	public void PlayGetPointanimation(float progress) { }

	public void SetAnimationTrigger() { }

	public void SetLastCarImage(int carIndex) { }

	public void SetNextCarImageAndText(int carIndex) { }

	[IteratorStateMachine(typeof(<SetProgressBarText>d__16))]
	public IEnumerator SetProgressBarText(float delay, float progress = -1) { }

	public void SetSliderBar(float progress) { }

	public void SetSliderColor(Vector3 color) { }

	public void TriggerAnimation() { }

	private void Update() { }

}


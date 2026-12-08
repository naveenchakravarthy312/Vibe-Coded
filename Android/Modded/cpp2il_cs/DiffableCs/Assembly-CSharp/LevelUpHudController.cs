//Type is in global namespace

public class LevelUpHudController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <GetReward>d__16 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public LevelUpHudController <>4__this; //Field offset: 0x20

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
		public <GetReward>d__16(int <>1__state) { }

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

	public Text levelText; //Field offset: 0x20
	public GameObject raceLineIcon; //Field offset: 0x28
	public GameObject parkingIcon; //Field offset: 0x30
	public GameObject diamondIcon; //Field offset: 0x38
	public GameObject coinIcon; //Field offset: 0x40
	public RectTransform diamondPanel; //Field offset: 0x48
	public RectTransform[] diamond; //Field offset: 0x50
	public Text startPointText; //Field offset: 0x58
	public Slider levelSlider; //Field offset: 0x60
	public Int32[] startSliderPoint; //Field offset: 0x68
	private int diamaontCount; //Field offset: 0x70
	private double coinCount; //Field offset: 0x78
	private GameObject _circleParticle; //Field offset: 0x80

	public LevelUpHudController() { }

	[IteratorStateMachine(typeof(<GetReward>d__16))]
	public IEnumerator GetReward() { }

	private void OnDisable() { }

	public void SetLevelUpPage(int level) { }

	public void SetNavigationSlider(int level) { }

}


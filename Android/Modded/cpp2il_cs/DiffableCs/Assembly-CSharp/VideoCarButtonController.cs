//Type is in global namespace

public class VideoCarButtonController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <InitButton>d__17 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public VideoCarButtonController <>4__this; //Field offset: 0x20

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
		public <InitButton>d__17(int <>1__state) { }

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

	private const float videoRefreshTime = 60; //Field offset: 0x0
	public static VideoCarButtonController ins; //Field offset: 0x0
	public Image carImg; //Field offset: 0x20
	public Text carIndexTxt; //Field offset: 0x28
	public Button buyButton; //Field offset: 0x30
	public Image animationImage; //Field offset: 0x38
	public Image adsIcon; //Field offset: 0x40
	public Text txtWatch; //Field offset: 0x48
	public Image gemIcon; //Field offset: 0x50
	public Text txtGemCount; //Field offset: 0x58
	private int carIndex; //Field offset: 0x60
	private bool isAnimating; //Field offset: 0x64
	private bool rewarded; //Field offset: 0x65
	private STRUCT_car LastCar; //Field offset: 0x68

	public VideoCarButtonController() { }

	[CompilerGenerated]
	private void <BuyCar>b__19_0(bool callBack) { }

	public void AdsReward() { }

	private void Awake() { }

	public void BuyCar() { }

	[IteratorStateMachine(typeof(<InitButton>d__17))]
	public IEnumerator InitButton() { }

	private void SetButton(int carId, Sprite carSprite) { }

	private void Start() { }

	private void Update() { }

}


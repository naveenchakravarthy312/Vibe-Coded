//Type is in global namespace

public class GameHudController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <HideMsg>d__31 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public float hideAfterSeconds; //Field offset: 0x20
		public GameHudController <>4__this; //Field offset: 0x28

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
		public <HideMsg>d__31(int <>1__state) { }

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

	public static GameHudController ins; //Field offset: 0x0
	public Text coinText; //Field offset: 0x20
	public Text topCoinText; //Field offset: 0x28
	public Text levelText; //Field offset: 0x30
	public Slider xpSlider; //Field offset: 0x38
	public Text coinEstimation; //Field offset: 0x40
	public Text diamondQuantityText; //Field offset: 0x48
	public Text goldQuantityText; //Field offset: 0x50
	public Text userNameText; //Field offset: 0x58
	public GameObject levelBar; //Field offset: 0x60
	public GameObject topCoin; //Field offset: 0x68
	public GameObject TopStatistic; //Field offset: 0x70
	public GameObject warningMsg; //Field offset: 0x78
	public Text messageText; //Field offset: 0x80
	public Text logger; //Field offset: 0x88

	public GameHudController() { }

	private void Awake() { }

	public void CheckEnablingInstallBikeIcon(ENUM_boxMode boxMode) { }

	[IteratorStateMachine(typeof(<HideMsg>d__31))]
	private IEnumerator HideMsg(float hideAfterSeconds) { }

	public void HideTopStatistic() { }

	public void SetAddCoinText(string coin) { }

	public void SetCoinEstimation(string coin) { }

	public void SetCoinText(string coin) { }

	public void SetDiamondQuantityText(string diamondQuantity) { }

	public void SetGoldQuantitytext(string goldQuantity) { }

	public void SetLevelBarGui(double currentXp, double allXp) { }

	public void SetLevelNumber(int currentLevel) { }

	public void SetUserNameText() { }

	public void ShowCoinInsteadOfLevelBar() { }

	public void ShowLevelBarInsteadOfCoin() { }

	public void ShowMsg(string msg, float hideAfterSeconds = 2) { }

	public void ShowTopStatistic() { }

	private void Start() { }

}


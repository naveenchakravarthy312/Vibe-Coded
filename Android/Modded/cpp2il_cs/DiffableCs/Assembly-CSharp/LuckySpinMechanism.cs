//Type is in global namespace

public class LuckySpinMechanism : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <CoolDownButton>d__19 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public LuckySpinMechanism <>4__this; //Field offset: 0x20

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
		public <CoolDownButton>d__19(int <>1__state) { }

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
	private sealed class <StopRounding>d__18 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public LuckySpinMechanism <>4__this; //Field offset: 0x20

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
		public <StopRounding>d__18(int <>1__state) { }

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

	public static LuckySpinMechanism ins; //Field offset: 0x0
	private byte _chancesQuantity; //Field offset: 0x20
	public Animator animator; //Field offset: 0x28
	private bool isRounding; //Field offset: 0x30
	private bool vidButtonCoolDown; //Field offset: 0x31
	public Button watchingByAdButton; //Field offset: 0x38
	public Button UsingDiamondButotn; //Field offset: 0x40
	public Text chancesQuantityText; //Field offset: 0x48
	private ENUM_luckyBonus _enumLuckySpinState; //Field offset: 0x50
	public GameObject exitButton; //Field offset: 0x58
	private TypeOfScene typeOfScene; //Field offset: 0x60

	public LuckySpinMechanism() { }

	[CompilerGenerated]
	private void <RoundByWatchingAd>b__20_0(bool callBack) { }

	public void AddToChancesQuantity() { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<CoolDownButton>d__19))]
	private IEnumerator CoolDownButton() { }

	public ENUM_luckyBonus GetLuckySpinState() { }

	public void GiveReward() { }

	public bool IfHaveChance() { }

	private void OnEnable() { }

	public void ReduceFromChancesQuantity() { }

	public void RoundByDiamond() { }

	public void RoundByWatchingAd() { }

	private void StartRounding() { }

	[IteratorStateMachine(typeof(<StopRounding>d__18))]
	public IEnumerator StopRounding() { }

	public void UpdateAdButtonInteractability() { }

}


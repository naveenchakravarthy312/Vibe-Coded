//Type is in global namespace

public class GoldHudManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <HoldAction>d__16 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public float delay; //Field offset: 0x20
		public GoldHudManager <>4__this; //Field offset: 0x28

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
		public <HoldAction>d__16(int <>1__state) { }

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

	public static GoldHudManager ins; //Field offset: 0x0
	public InputField goldToExchangeText; //Field offset: 0x20
	public Text coinNeededText; //Field offset: 0x28
	public Button ExchangeButton; //Field offset: 0x30
	public Text ExchangeRateText; //Field offset: 0x38
	public Text ExchangeRateOffRate; //Field offset: 0x40
	private double currentGold; //Field offset: 0x48
	private bool isAllowedToExchange; //Field offset: 0x50
	private int holdActoin; //Field offset: 0x54
	private int ratioCount; //Field offset: 0x58
	private Coroutine holdButton; //Field offset: 0x60

	public GoldHudManager() { }

	public void AddOne(int ratio = 1) { }

	private void Awake() { }

	public void EndTriggerInputField() { }

	public void Exchange() { }

	[IteratorStateMachine(typeof(<HoldAction>d__16))]
	public IEnumerator HoldAction(float delay) { }

	public void HoldAddKey() { }

	public void HoldReduceKey() { }

	public double HowManyCoinByGold(double goldQuantity) { }

	private void OnEnable() { }

	public void OnValueChange() { }

	public void PointerUp() { }

	public void ReduceOne(int ratio = 1) { }

	public void SetMax() { }

	public void SetMin() { }

	private void UpdateGoldText(string goldQuantity) { }

	private void UpdateRequiredCoinToExchange(string coinQuantity) { }

	public void UpdateStatistics() { }

}


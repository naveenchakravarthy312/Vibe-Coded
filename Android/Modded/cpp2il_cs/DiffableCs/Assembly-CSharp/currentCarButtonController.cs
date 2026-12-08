//Type is in global namespace

public class currentCarButtonController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <InitButton>d__9 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public currentCarButtonController <>4__this; //Field offset: 0x20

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
		public <InitButton>d__9(int <>1__state) { }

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

	public static currentCarButtonController ins; //Field offset: 0x0
	public Image carImg; //Field offset: 0x20
	public Text carIndexTxt; //Field offset: 0x28
	public Text coinText; //Field offset: 0x30
	public Button buyButton; //Field offset: 0x38
	private int carIndex; //Field offset: 0x40
	private double latestCostDouble; //Field offset: 0x48

	public currentCarButtonController() { }

	public bool AbilityToBuyCar() { }

	private void Awake() { }

	public void BuyCar(int slotIndex) { }

	[IteratorStateMachine(typeof(<InitButton>d__9))]
	public IEnumerator InitButton() { }

	private void SetButton(int carId, Sprite carSprite, double latestCost) { }

	private void Start() { }

	public void UpdateCarBuyablePossibility() { }

	public void UpdateCarCostAfterBuying() { }

}


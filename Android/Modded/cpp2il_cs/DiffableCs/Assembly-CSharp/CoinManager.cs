//Type is in global namespace

public class CoinManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <AddCoinDelay>d__8 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public double prize; //Field offset: 0x20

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
		public <AddCoinDelay>d__8(int <>1__state) { }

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

	public static CoinManager ins; //Field offset: 0x0
	private static double quantity; //Field offset: 0x8
	private static double totalCoinEarned; //Field offset: 0x10

	public CoinManager() { }

	public static void Add(double _quantity) { }

	[IteratorStateMachine(typeof(<AddCoinDelay>d__8))]
	public IEnumerator AddCoinDelay(double prize) { }

	private void Awake() { }

	public static double GetQuantity() { }

	public static double GetTotalQuantity() { }

	public void LoadLatestAndTotalCoin() { }

	public static void Reduce(double _quantity) { }

	public void SaveLatestAndTotalCoin() { }

}


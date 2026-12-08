//Type is in global namespace

public class DiamondManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <ShowDiamondCollect>d__11 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18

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
		public <ShowDiamondCollect>d__11(int <>1__state) { }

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

	public static DiamondManager ins; //Field offset: 0x0
	private static double quantity; //Field offset: 0x8
	private static int offlineDiamondTransaction; //Field offset: 0x10
	private int lastGetDiamondTime; //Field offset: 0x20

	public DiamondManager() { }

	public static void Add(double _quantity) { }

	public void AddDailyDiamond() { }

	public void AddFreeDiamond(int diamond) { }

	private void Awake() { }

	public static double GetQuantity() { }

	public void LoadDiamondQuantity() { }

	public static void Reduce(double _quantity) { }

	public void SaveDiamondQuantity() { }

	public void SetLastDiamondTime() { }

	[IteratorStateMachine(typeof(<ShowDiamondCollect>d__11))]
	private IEnumerator ShowDiamondCollect() { }

}


//Type is in global namespace

public class CommonFunctions : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <WaitSeconds>d__17 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public int seconds; //Field offset: 0x20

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
		public <WaitSeconds>d__17(int <>1__state) { }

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

	private static String[] _unitLetters; //Field offset: 0x0
	public static CommonFunctions ins; //Field offset: 0x8
	private double awakeTime; //Field offset: 0x20
	private Random rnd; //Field offset: 0x28

	public CommonFunctions() { }

	private void Awake() { }

	private static void CalculateUnits() { }

	public double GenerateRandomDouble() { }

	public float GenerateRandomFloat(float min, float max) { }

	public static int GetCoinQuantity(double quantity) { }

	public static Vector3 GetRgbFromHex(string hex) { }

	public static string GetShowableCoinQuantity(double quantity) { }

	public static string GetShowableCoinWithUnit(double quantity) { }

	public static string GetUnitByArrayIndex(int index) { }

	public static string GetUnitByDigitCount(int digitCount) { }

	public static bool IsInRate(int rate) { }

	public void PrintTimeStamp(string debugLog, string url) { }

	public List<Int32> SortingList(List<Int32> array) { }

	public static double TurnToPercentage(double allVal, double givenVal) { }

	[IteratorStateMachine(typeof(<WaitSeconds>d__17))]
	public static IEnumerator WaitSeconds(int seconds) { }

}


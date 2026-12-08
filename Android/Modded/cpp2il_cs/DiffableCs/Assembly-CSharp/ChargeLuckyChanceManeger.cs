//Type is in global namespace

public class ChargeLuckyChanceManeger : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <DisableTagAtStartCheck>d__9 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public ChargeLuckyChanceManeger <>4__this; //Field offset: 0x20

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
		public <DisableTagAtStartCheck>d__9(int <>1__state) { }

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
	private sealed class <Timer>d__12 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public ChargeLuckyChanceManeger <>4__this; //Field offset: 0x20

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
		public <Timer>d__12(int <>1__state) { }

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

	public static ChargeLuckyChanceManeger ins; //Field offset: 0x0
	public Text timerText; //Field offset: 0x20
	private Int32[] chance_LastCharge; //Field offset: 0x28
	private int timer; //Field offset: 0x30
	private DateTime lastCheckDate; //Field offset: 0x38
	public bool gotChances; //Field offset: 0x40

	public ChargeLuckyChanceManeger() { }

	[CompilerGenerated]
	private bool <DisableTagAtStartCheck>b__9_0() { }

	private void Awake() { }

	public void CalculateChance() { }

	public void CheckDateChange() { }

	[IteratorStateMachine(typeof(<DisableTagAtStartCheck>d__9))]
	public IEnumerator DisableTagAtStartCheck() { }

	public int GetCountChance() { }

	public int GetLastChargeTime() { }

	public void LoadLastChargeChance() { }

	public void SaveLastChargeChance() { }

	public void SetChanceCount(int chance) { }

	public void SetLastChargeTime(int time) { }

	public void SetTimer() { }

	private void Start() { }

	[IteratorStateMachine(typeof(<Timer>d__12))]
	private IEnumerator Timer() { }

}


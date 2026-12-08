//Type is in global namespace

public class UfoManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <DelayStart>d__9 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public UfoManager <>4__this; //Field offset: 0x20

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
		public <DelayStart>d__9(int <>1__state) { }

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
	private sealed class <StartTimer>d__19 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public UfoManager <>4__this; //Field offset: 0x20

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
		public <StartTimer>d__19(int <>1__state) { }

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

	public static UfoManager ins; //Field offset: 0x0
	public GameObject ufoPrefab; //Field offset: 0x20
	[HideInInspector]
	public int remainingTime; //Field offset: 0x28
	public int showUfoWindowState; //Field offset: 0x2C
	private ENUM_luckyBonus luckyBonus; //Field offset: 0x30
	private int showUfoPageCounter; //Field offset: 0x34

	public UfoManager() { }

	[CompilerGenerated]
	private void <WatchAdsButton>b__13_0(bool callBack) { }

	private void Awake() { }

	public void CounterShowingWindow() { }

	[IteratorStateMachine(typeof(<DelayStart>d__9))]
	private IEnumerator DelayStart() { }

	public void DiamondButton() { }

	public void FreeButton() { }

	public void GetBonusByClick() { }

	public int GetUfoPageCounter() { }

	public void GiveReward() { }

	private void InstantiateHelicopter(bool isfirst = false) { }

	public void RandomBonus() { }

	public void SetTimer() { }

	public void SetUfoBonusElements() { }

	private void Start() { }

	public void StartGenerateHelicopter() { }

	[IteratorStateMachine(typeof(<StartTimer>d__19))]
	private IEnumerator StartTimer() { }

	public void WatchAdsButton() { }

}


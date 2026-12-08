//Type is in global namespace

public class SpeedBoosterManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <DelayStart>d__21 : IEnumerator<Object>, IEnumerator, IDisposable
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
		public <DelayStart>d__21(int <>1__state) { }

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
	private sealed class <StartTimer>d__20 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public SpeedBoosterManager <>4__this; //Field offset: 0x20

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
		public <StartTimer>d__20(int <>1__state) { }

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

	public static SpeedBoosterManager ins; //Field offset: 0x0
	private bool isTimerRunning; //Field offset: 0x20
	private int turboSorting; //Field offset: 0x24
	public SpeedBoosterGuiManager SpeedBoosterGuiManager; //Field offset: 0x28
	[HideInInspector]
	public int remainingTime; //Field offset: 0x30
	[HideInInspector]
	public bool getSpeedx2; //Field offset: 0x34
	[HideInInspector]
	public bool firstTimeSpeedx2; //Field offset: 0x35

	public SpeedBoosterManager() { }

	[CompilerGenerated]
	private void <BoostByWatchingAd>b__12_0(bool callBack) { }

	private void AddToRemainingTimeAndPlayTimer() { }

	private void Awake() { }

	public void BoostByLuckySpin() { }

	public void BoostByUsingDiamond() { }

	public void BoostByWatchingAd() { }

	public void BoostSpeed2XByTime(int minute) { }

	[IteratorStateMachine(typeof(<DelayStart>d__21))]
	private IEnumerator DelayStart() { }

	public bool GetIsBoosterRunning() { }

	public bool GetRunnigTimer() { }

	public int GetTurboSorting() { }

	public void GiveReward() { }

	public void LoadRemainingTime(bool pause) { }

	private void MakeCarsSpeedFaster() { }

	private void MakeCarsSpeedNormal() { }

	public void PlayAnimaitionAndSoundAfterSpeedx2() { }

	public void SaveRemainingTime() { }

	private void SetTimerWithMin(int minute) { }

	public void SetTurboSorting(int order) { }

	[IteratorStateMachine(typeof(<StartTimer>d__20))]
	private IEnumerator StartTimer() { }

}


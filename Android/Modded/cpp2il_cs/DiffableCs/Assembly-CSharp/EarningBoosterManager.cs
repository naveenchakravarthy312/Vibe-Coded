//Type is in global namespace

public class EarningBoosterManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <DelayStart>d__12 : IEnumerator<Object>, IEnumerator, IDisposable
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
		public <DelayStart>d__12(int <>1__state) { }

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
	private sealed class <StartTimer>d__11 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public EarningBoosterManager <>4__this; //Field offset: 0x20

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
		public <StartTimer>d__11(int <>1__state) { }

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

	public static EarningBoosterManager ins; //Field offset: 0x0
	private bool isTimerRunning; //Field offset: 0x20
	private ENUM_RewardItems getBy; //Field offset: 0x24
	[HideInInspector]
	public int remainingTime; //Field offset: 0x28
	[HideInInspector]
	public bool getEarningx5; //Field offset: 0x2C

	public EarningBoosterManager() { }

	public void AddToRemainingTimeAndPlayTimer(int time) { }

	private void Awake() { }

	public void BoostByLuckySpin(int time, ENUM_RewardItems reward, Nullable<Boolean> FromDailyReward = null) { }

	[IteratorStateMachine(typeof(<DelayStart>d__12))]
	private IEnumerator DelayStart() { }

	public bool GetIsBoosterRuning() { }

	public ENUM_RewardItems GetReewardItem() { }

	public void LoadRemainingTime() { }

	private void MakeCarsEarningIncrease() { }

	private void MakeCarsEarningNormal() { }

	public void PlayAnimaitionAndSoundAfterEarningx5() { }

	public void SaveRemainingTime() { }

	public void SetRewardItem(ENUM_RewardItems item) { }

	[IteratorStateMachine(typeof(<StartTimer>d__11))]
	private IEnumerator StartTimer() { }

}


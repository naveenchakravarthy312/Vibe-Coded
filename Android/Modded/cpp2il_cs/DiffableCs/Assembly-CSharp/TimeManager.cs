//Type is in global namespace

public class TimeManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <OpenOfflineEarning>d__22 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public TimeManager <>4__this; //Field offset: 0x20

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
		public <OpenOfflineEarning>d__22(int <>1__state) { }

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
	private sealed class <StartDaily>d__20 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public bool _callback; //Field offset: 0x20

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
		public <StartDaily>d__20(int <>1__state) { }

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
	private sealed class <TimeStampToTimeDaily>d__13 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public double timeStamp; //Field offset: 0x20
		public TimeManager <>4__this; //Field offset: 0x28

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
		public <TimeStampToTimeDaily>d__13(int <>1__state) { }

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

	public static TimeManager ins; //Field offset: 0x0
	public static int absceneSeconds; //Field offset: 0x8
	public static bool openedDaily; //Field offset: 0xC
	public STRUCT_timeElement remainingTime; //Field offset: 0x20
	private double prize; //Field offset: 0x30
	public DateTime epochStart; //Field offset: 0x38
	private double savedPrize; //Field offset: 0x40
	private bool savedParticleShow; //Field offset: 0x48

	public TimeManager() { }

	[CompilerGenerated]
	private void <WaitThnStartDaily>b__19_0(bool _callback) { }

	private void Awake() { }

	public int CurrentTime_hour() { }

	public int CurrentTime_seconds() { }

	public long CurrentUTCTimeSeconds() { }

	public double DateTimeToTimeStamp(DateTime time) { }

	public void LoadTimeInSecondWhenQuittingAndLatestCoinEstimation(bool isPause) { }

	[IteratorStateMachine(typeof(<OpenOfflineEarning>d__22))]
	public IEnumerator OpenOfflineEarning() { }

	private void OpenOfflineEarningDelayAndDailyReward(double prize, bool activeParticle) { }

	public void SaveTimeInSecondWhenQuittingAndLatestCoinEstimation() { }

	[IteratorStateMachine(typeof(<StartDaily>d__20))]
	private IEnumerator StartDaily(bool _callback) { }

	[IteratorStateMachine(typeof(<TimeStampToTimeDaily>d__13))]
	public IEnumerator TimeStampToTimeDaily(double timeStamp) { }

	public STRUCT_timeElement TimeStampToTimeElement(double timeStamp) { }

	public STRUCT_timeElement TimeStampToTimeElementOffline(double timeStamp) { }

	public int Today() { }

	private void WaitThnStartDaily() { }

}


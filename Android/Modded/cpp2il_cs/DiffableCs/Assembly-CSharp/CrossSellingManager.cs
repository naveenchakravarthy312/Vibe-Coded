//Type is in global namespace

public class CrossSellingManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <CheckForCrossSelling>d__10 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public int time; //Field offset: 0x20
		public CrossSellingManager <>4__this; //Field offset: 0x28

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
		public <CheckForCrossSelling>d__10(int <>1__state) { }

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
	private sealed class <DelayStart>d__7 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public CrossSellingManager <>4__this; //Field offset: 0x20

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
		public <DelayStart>d__7(int <>1__state) { }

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

	public static CrossSellingManager ins; //Field offset: 0x0
	public bool timeToDropCrossSelling; //Field offset: 0x20
	public bool firstCrossSelling; //Field offset: 0x21
	public bool secondCrossSelling; //Field offset: 0x22
	private bool turnFlag; //Field offset: 0x23

	public CrossSellingManager() { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<CheckForCrossSelling>d__10))]
	private IEnumerator CheckForCrossSelling(int time = 600) { }

	private void CheckForReward() { }

	[IteratorStateMachine(typeof(<DelayStart>d__7))]
	private IEnumerator DelayStart() { }

	public void InstallFirstCross() { }

	public void InstallSecondCross() { }

	private void OnApplicationPause(bool pauseStatus) { }

	public void StartAfterLevelUp(bool firstCrossSelling) { }

	private bool timeToFirstCrossSelling() { }

	private bool timeToSecondCrossSelling() { }

}


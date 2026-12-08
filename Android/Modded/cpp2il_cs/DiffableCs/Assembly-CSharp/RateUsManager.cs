//Type is in global namespace

public class RateUsManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <GetDiamondReward>d__9 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public RateUsManager <>4__this; //Field offset: 0x20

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
		public <GetDiamondReward>d__9(int <>1__state) { }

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

	public static RateUsManager ins; //Field offset: 0x0
	private int rateFlag; //Field offset: 0x20
	private bool clickRateButton; //Field offset: 0x24

	public RateUsManager() { }

	private void Awake() { }

	public void CloseWindow() { }

	public void DontShowRateUs() { }

	[IteratorStateMachine(typeof(<GetDiamondReward>d__9))]
	private IEnumerator GetDiamondReward() { }

	public int GetRateState() { }

	public void LoadRateFlag() { }

	private void OnApplicationPause(bool pauseStatus) { }

	public void RateUsButton() { }

	public void SaveRateFlag() { }

	private void Start() { }

}


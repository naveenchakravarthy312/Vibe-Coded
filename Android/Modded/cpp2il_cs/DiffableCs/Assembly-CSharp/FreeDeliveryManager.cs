//Type is in global namespace

public class FreeDeliveryManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <InitializeFreeDeliveryBox>d__8 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public int delay; //Field offset: 0x20
		public FreeDeliveryManager <>4__this; //Field offset: 0x28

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
		public <InitializeFreeDeliveryBox>d__8(int <>1__state) { }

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

	public static FreeDeliveryManager ins; //Field offset: 0x0
	private double deliveryCoin; //Field offset: 0x20
	private double getCoin; //Field offset: 0x28
	private bool rewarded; //Field offset: 0x30

	public FreeDeliveryManager() { }

	[CompilerGenerated]
	private void <GetDeliveryCoinByAds>b__10_0(bool callBack) { }

	public void AddToCoin(double coin) { }

	public void AdsReward() { }

	private void Awake() { }

	public double GetDeliverCoin() { }

	public void GetDeliveryCoinByAds() { }

	public void GetFreeDelivery() { }

	[IteratorStateMachine(typeof(<InitializeFreeDeliveryBox>d__8))]
	public IEnumerator InitializeFreeDeliveryBox(int delay) { }

	private void OnApplicationPause(bool pauseStatus) { }

	public void SetDeliverCoin(double coin) { }

}


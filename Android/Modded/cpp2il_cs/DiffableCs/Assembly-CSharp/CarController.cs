//Type is in global namespace

public class CarController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <InstantaitRewardCoinTimer>d__25 : IEnumerator<Object>, IEnumerator, IDisposable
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
		public <InstantaitRewardCoinTimer>d__25(int <>1__state) { }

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

	private static bool instantiatRewardCoin; //Field offset: 0x0
	public static bool isCarsFaster; //Field offset: 0x1
	private Animator _animator; //Field offset: 0x20
	private STRUCT_car _currentCar; //Field offset: 0x28
	private double _coinEarning; //Field offset: 0xA8
	public Transform exhaustPosition; //Field offset: 0xB0
	public int carIndex; //Field offset: 0xB8
	public float movementSpeed; //Field offset: 0xBC
	private float initialSpeed; //Field offset: 0xC0

	private static CarController() { }

	public CarController() { }

	public void BackToReferenceSlot() { }

	public void DesableFireAnimation() { }

	public void DesableTurboParticle() { }

	public void EnableFireAnimation() { }

	public void EnableTurboParticle() { }

	public int GetCarIndex() { }

	public double GetCoinEarning() { }

	[IteratorStateMachine(typeof(<InstantaitRewardCoinTimer>d__25))]
	private static IEnumerator InstantaitRewardCoinTimer() { }

	public void MakeCarsEarningIncrease() { }

	public void MakeCarsEarningNormal() { }

	public void MakeCarsSpeedFaster(int percentage) { }

	public void MakeCarsSpeedFaster() { }

	public void MakeCarsSpeedFasterShip(int percentage) { }

	public void MakeCarsSpeedNormal() { }

	private void OnTriggerEnter2D(Collider2D col) { }

	public void SetCoinEarning(double newEarning) { }

	private void SetMovementSpeed(float speed) { }

	private void Start() { }

}


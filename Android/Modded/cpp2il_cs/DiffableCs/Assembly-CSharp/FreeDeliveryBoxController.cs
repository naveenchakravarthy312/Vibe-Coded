//Type is in global namespace

public class FreeDeliveryBoxController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <CheckingِDesirdParking>d__6 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public FreeDeliveryBoxController <>4__this; //Field offset: 0x20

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
		public <CheckingِDesirdParking>d__6(int <>1__state) { }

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

	private Transform desiredSlotPosition; //Field offset: 0x20
	public Animator _animator; //Field offset: 0x28
	private int slotParking; //Field offset: 0x30
	private bool isClickable; //Field offset: 0x34
	public GameObject boxParticle; //Field offset: 0x38

	public FreeDeliveryBoxController() { }

	[IteratorStateMachine(typeof(<CheckingِDesirdParking>d__6))]
	private IEnumerator CheckingِDesirdParking() { }

	private void CollisionParkingAnimation() { }

	private void DestroyBox() { }

	public void DroppOffRandomBox(int slotIndex) { }

	private void OnMouseDown() { }

}


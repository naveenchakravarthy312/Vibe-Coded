//Type is in global namespace

public class CarDrag : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <BackToParking>d__15 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public CarDrag <>4__this; //Field offset: 0x20
		public Action<Boolean> callBack; //Field offset: 0x28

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
		public <BackToParking>d__15(int <>1__state) { }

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
	private sealed class <Move_Routine>d__28 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public Transform transform; //Field offset: 0x20
		public Vector3 from; //Field offset: 0x28
		public Vector3 to; //Field offset: 0x34
		public CarDrag <>4__this; //Field offset: 0x40
		private float <t>5__2; //Field offset: 0x48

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
		public <Move_Routine>d__28(int <>1__state) { }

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

	private ParkedCarController _parkedCarController; //Field offset: 0x20
	private Vector3 dist; //Field offset: 0x28
	private Vector2 pos; //Field offset: 0x34
	private bool backToParking; //Field offset: 0x3C
	private bool tutorialLvl12Check; //Field offset: 0x3D
	private bool tutorialLvl11Check; //Field offset: 0x3E
	public GameObject PreOriginSlot; //Field offset: 0x40
	public GameObject originSlot; //Field offset: 0x48
	public GameObject destinationSlot; //Field offset: 0x50
	public bool isDraggable; //Field offset: 0x58
	public bool inBox; //Field offset: 0x59
	public bool isDragging; //Field offset: 0x5A
	public bool isMerging; //Field offset: 0x5B
	public int carIndex; //Field offset: 0x5C
	private bool MouseAsButton; //Field offset: 0x60

	public CarDrag() { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<BackToParking>d__15))]
	public IEnumerator BackToParking(Action<Boolean> callBack) { }

	public void BackToPrePos() { }

	private void CheckWithDistance() { }

	private void CheckWithRaycast() { }

	public void InitAutoMerge() { }

	public void MakeCarDraggable() { }

	public void MakeCarUndraggable() { }

	public void MakeNewCarToSlot(Vector3 carPos) { }

	[IteratorStateMachine(typeof(<Move_Routine>d__28))]
	private IEnumerator Move_Routine(Transform transform, Vector3 from, Vector3 to) { }

	private void OnMouseDown() { }

	private void OnMouseDrag() { }

	private void OnMouseUp() { }

	private void OnMouseUpAsButton() { }

	public void SetBackToParkingFromTutorial() { }

}


//Type is in global namespace

public class MergingMechanism : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <AddXp>d__18 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public int carIndex; //Field offset: 0x20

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
		public <AddXp>d__18(int <>1__state) { }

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
	private sealed class <DeleteCarsAfterMerge>d__15 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public MergingMechanism <>4__this; //Field offset: 0x20
		public int _firstSlotIndex; //Field offset: 0x28
		public int _secondSlotIndex; //Field offset: 0x2C
		public int _firstCarIndex; //Field offset: 0x30
		public GameObject _secondCar; //Field offset: 0x38
		public GameObject _firstCar; //Field offset: 0x40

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
		public <DeleteCarsAfterMerge>d__15(int <>1__state) { }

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

	private static GameObject _firstCar; //Field offset: 0x0
	private static CarDrag _firstCarDragComponent; //Field offset: 0x8
	private static int _firstSlotIndex; //Field offset: 0x10
	private static int _firstCarIndex; //Field offset: 0x14
	private static GameObject _secondCar; //Field offset: 0x18
	private static CarDrag _secondCarDragComponent; //Field offset: 0x20
	private static int _secondSlotIndex; //Field offset: 0x28
	private static int _secondCarIndex; //Field offset: 0x2C
	public static MergingMechanism ins; //Field offset: 0x30
	public GameObject roundingFX; //Field offset: 0x20
	public bool isMergingInProgress; //Field offset: 0x28

	public MergingMechanism() { }

	[IteratorStateMachine(typeof(<AddXp>d__18))]
	private IEnumerator AddXp(int carIndex) { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<DeleteCarsAfterMerge>d__15))]
	public IEnumerator DeleteCarsAfterMerge(GameObject _firstCar, GameObject _secondCar, int _firstSlotIndex, int _secondSlotIndex, int _firstCarIndex) { }

	public bool MergeCars() { }

	public void RemoveUsedSlotsFromParking(int firstSlot, int secondSlot) { }

	public static void SetCars(GameObject firstCar, GameObject secondCar) { }

	public void UnlockNewCar(int _firstCarIndex) { }

	public static void UnsetCars() { }

}


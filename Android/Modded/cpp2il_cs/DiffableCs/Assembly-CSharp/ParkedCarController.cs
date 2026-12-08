//Type is in global namespace

public class ParkedCarController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <CheckingِDesirdParking>d__36 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public ParkedCarController <>4__this; //Field offset: 0x20
		public int slotIndex; //Field offset: 0x28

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
		public <CheckingِDesirdParking>d__36(int <>1__state) { }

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

	private CarDrag carDrag; //Field offset: 0x20
	private Rigidbody2D carRigidbody; //Field offset: 0x28
	private Transform desiredSlotPosition; //Field offset: 0x30
	private int mask; //Field offset: 0x38
	private Collider2D isLighter; //Field offset: 0x40
	private AudioSource audioSource; //Field offset: 0x48
	private Vector3 normalScale; //Field offset: 0x50
	private Vector3 scaledScale; //Field offset: 0x5C
	[HideInInspector]
	public Color color; //Field offset: 0x68
	[HideInInspector]
	public bool isInTriggerWithStartPoint; //Field offset: 0x78
	[HideInInspector]
	public bool isInTriggerWithParkingLot; //Field offset: 0x79
	[HideInInspector]
	public bool isinTriggerWithTrash; //Field offset: 0x7A
	[HideInInspector]
	public bool isInTriggerWithSameCar; //Field offset: 0x7B
	[HideInInspector]
	public bool isInTriggerWithAnotherCar; //Field offset: 0x7C
	[HideInInspector]
	public bool isFirstTime; //Field offset: 0x7D
	[HideInInspector]
	public bool isItIllusion; //Field offset: 0x7E
	public bool isItFirstCross; //Field offset: 0x7F
	public bool isItSecondCross; //Field offset: 0x80
	public bool isItReward; //Field offset: 0x81
	public bool isItOneTimeOffer; //Field offset: 0x82
	public bool isItVip; //Field offset: 0x83
	[HideInInspector]
	public GameObject carIllusionWhileDragging; //Field offset: 0x88
	public GameObject giftBox; //Field offset: 0x90
	private ParkedCarController selectedCar; //Field offset: 0x98
	private List<GameObject> startPoint; //Field offset: 0xA0
	private List<GameObject> trashPoint; //Field offset: 0xA8
	public GameObject selectedObj; //Field offset: 0xB0
	public List<Single> Distances; //Field offset: 0xB8
	public bool CheckForParking; //Field offset: 0xC0
	public ParkedCarController[] pccs; //Field offset: 0xC8

	public ParkedCarController() { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<CheckingِDesirdParking>d__36))]
	private IEnumerator CheckingِDesirdParking(int slotIndex) { }

	public void DistanceChecker(bool IsFast) { }

	public void DroppOffRandomBox(int slotIndex, ENUM_boxMode enumBoxMode) { }

	public void InactiveTriggerFlag() { }

	public void MakeCarIllusionWhileDragging(Vector3 insPos) { }

	public void MakeItDarker() { }

	public void MakeItLighter() { }

	public void MakeItOpaque() { }

	public void MakeItTransparent() { }

	private void OnTriggerStay2D(Collider2D col) { }

	public void PlayChangeSound() { }

	public void PlayDropToRace() { }

	public void PlayMergeSound() { }

	public void RaycastChecker() { }

	public void RefreshDestinationColor() { }

	public void RefreshFreeCarLot() { }

	private void Update() { }

}


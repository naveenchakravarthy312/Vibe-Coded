//Type is in global namespace

public class ParkingLotManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <CheckingFreeSlotForBox>d__36 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public ParkingLotManager <>4__this; //Field offset: 0x20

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
		public <CheckingFreeSlotForBox>d__36(int <>1__state) { }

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
	private sealed class <InitAfterStart>d__18 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public ParkingLotManager <>4__this; //Field offset: 0x20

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
		public <InitAfterStart>d__18(int <>1__state) { }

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

	public static ParkingLotManager ins; //Field offset: 0x0
	public GameObject slotBoarder; //Field offset: 0x20
	private STRUCT_parkingLot currentParking; //Field offset: 0x28
	public GameObject currentInstantiatedParking; //Field offset: 0x38
	private Dictionary<Int32, Int32> usedParkingLot; //Field offset: 0x40
	private Dictionary<Int32, Boolean> undraggableCarsByLotIndex; //Field offset: 0x48
	private List<Int32> freeParkingLotIndexes; //Field offset: 0x50
	private List<Int32> carInBoxByLotIdex; //Field offset: 0x58
	private bool isLoadedCar; //Field offset: 0x60
	private bool _areParkingCarsSaved; //Field offset: 0x61

	public ParkingLotManager() { }

	public void AddBoxCar(int slotIndex) { }

	public void AddToFreeParkingList(int slot) { }

	public void AddUndraggableCar(int slotIndex, bool isDraggable) { }

	public void AddUsedParkingLotIndex(int slotIndex, int carIndex) { }

	private void Awake() { }

	public void ChangeCarPos(GameObject car, GameObject originSlot, GameObject destinationSlot) { }

	public void ChangingCarPositionWhenExpiredSub() { }

	[IteratorStateMachine(typeof(<CheckingFreeSlotForBox>d__36))]
	private IEnumerator CheckingFreeSlotForBox() { }

	public void DeleteInstantiatedCarByLotIndex(int parkingLotIndex) { }

	public void DeletePreviousCarsInParking() { }

	public void DeleteSlotBoarders() { }

	public void GenerateButtonCar(int carIndex, int slotIndex = -1) { }

	public void GenerateRandomCar(int carIndex) { }

	public int GetCarIndexBySlotIndex(int slotIndex) { }

	public List<Int32> GetCarIndexInParkings() { }

	public int GetCarQuantityInParkingByIndex(int carIndex) { }

	public int GetDraggableCarIndex(int slotIndex) { }

	public int GetFreeParkingByIndex(int index) { }

	public int GetFreeRandomParking() { }

	public GameObject GetInstantiateCarInSlotByIndex(int slotIndex, int carIndex, bool transparent) { }

	public GameObject GetParkingSlotByIndex(int index) { }

	public int GetParkingSlotCount() { }

	public SingleParkLotController GetSingleParkLotControllerBySlotIndex(int slotIndex) { }

	public Vector3 GetSingleParkLotPosition(int slotIndex) { }

	public GameObject GetVipSlot() { }

	[IteratorStateMachine(typeof(<InitAfterStart>d__18))]
	private IEnumerator InitAfterStart() { }

	private void InitSavedCarsInParking() { }

	public void InstantiateAndAddToUsed(int slotIndex, int carIndex) { }

	public GameObject InstantiateCarInSlotByIndex(int slotIndex, int carIndex, bool levelUp, bool isValidCount) { }

	public void InstantiateCurrentParkingLot() { }

	public bool IsDestinationFull(int destinationSlotIndex) { }

	public bool IsParkingFull() { }

	public void LevelUpMap(bool gotoNextLevel = true) { }

	public void LoadDraggableAndUndraggableCarsInTheParking() { }

	public void MakeBordeInParkingByIndex(int carIndex, int slotIndex) { }

	public void MemberShipMap() { }

	public void RemoveAllInBoxCar() { }

	public void RemoveBoxCar(int slotIndex) { }

	public void RemoveFromFreeParkingList(int slot) { }

	public void RemoveNonCarBox(int bikeIndex) { }

	public void RemoveThreeOrLessForBooster(int carIndex) { }

	public void RemoveUndraggableCar(int slotIndex) { }

	public void RemoveUsedParkingLotIndex(int slotIndex) { }

	public void SaveDraggableAndUndraggableCarsInTheParking() { }

	public void SetCurrentParkingLot(int levelIndex) { }

	public void SetFreeParkingLotIndexes() { }

	public void SetplateNumber(int slotIndex, int carIndex) { }

	private void Start() { }

	public void UpdateCarsInRace() { }

}


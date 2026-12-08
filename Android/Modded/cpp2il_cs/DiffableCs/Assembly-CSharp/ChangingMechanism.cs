//Type is in global namespace

public class ChangingMechanism : MonoBehaviour
{
	private static GameObject _firstCar; //Field offset: 0x0
	private static CarDrag _firstCarDragComponent; //Field offset: 0x8
	private static int _firstSlotIndex; //Field offset: 0x10
	private static int _firstCarIndex; //Field offset: 0x14
	private static GameObject _secondCar; //Field offset: 0x18
	private static CarDrag _secondCarDragComponent; //Field offset: 0x20
	private static int _secondSlotIndex; //Field offset: 0x28
	private static int _secondCarIndex; //Field offset: 0x2C
	private static Vector3 secondPosition; //Field offset: 0x30
	public static ChangingMechanism ins; //Field offset: 0x40

	public ChangingMechanism() { }

	public void AddUsedSlotsFromParking() { }

	private void Awake() { }

	public bool ChangeCarPosition() { }

	public void RemoveUsedSlotsFromParking() { }

	public static void SetCars(GameObject firstCar, GameObject secondCar) { }

}


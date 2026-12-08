//Type is in global namespace

public class ParkingLotRepository : MonoBehaviour
{
	public static ParkingLotRepository ins; //Field offset: 0x0
	public STRUCT_parkingLot[] parkingLot; //Field offset: 0x20

	public ParkingLotRepository() { }

	private void Awake() { }

	public STRUCT_parkingLot GetParkingLotByLevel(int level) { }

	public GameObject GetParkingSlotByIndex(int index) { }

}


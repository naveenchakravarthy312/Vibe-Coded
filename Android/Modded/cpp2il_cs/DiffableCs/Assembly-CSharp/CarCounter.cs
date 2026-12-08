//Type is in global namespace

public class CarCounter : MonoBehaviour
{
	public static CarCounter ins; //Field offset: 0x0
	private Int32[] counterCentralCar; //Field offset: 0x20
	private Int32[] counterSpaceCar; //Field offset: 0x28
	private Int32[] counterThunderCar; //Field offset: 0x30
	private int mergeCar; //Field offset: 0x38

	public CarCounter() { }

	private void Awake() { }

	public int GetCountCarByIndex(int index, ENUM_raceType raceType) { }

	public int GetCountMergeCar() { }

	public void LoadCarCounter() { }

	public void ResetMergeCar() { }

	public void SaveCarCounter() { }

	public void SetCountCarByIndex(int index, ENUM_raceType raceType) { }

	public void SetCountMergeCar() { }

	public void SetNegativeCarbyIndex(int index, ENUM_raceType raceType) { }

}


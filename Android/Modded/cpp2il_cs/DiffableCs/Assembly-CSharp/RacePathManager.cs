//Type is in global namespace

public class RacePathManager : MonoBehaviour
{
	public static RacePathManager ins; //Field offset: 0x0
	private int carLimit; //Field offset: 0x20
	private int currentCarQuantityInRace; //Field offset: 0x24
	private float carAnimationTime; //Field offset: 0x28
	[HideInInspector]
	public double incomePerSec; //Field offset: 0x30
	public Dictionary<Int32, CarController> carsInRace; //Field offset: 0x38

	public RacePathManager() { }

	public void AddToEstimation(int carIndex) { }

	public void AddToRace(int carIndex, int referSlotIndex) { }

	private void Awake() { }

	public void CalculateCoinPerSec() { }

	public int GetCarInRace() { }

	public int GetCarQuantityInRaceByIndex(int carIndex) { }

	public void Make_x2_CoinPerSec() { }

	public void Make_x5_CoinPerSec() { }

	public void MakeNormalCoinEndOfX2() { }

	public void MakeNormalCoinPerSec() { }

	public void ReduceFromEstimation(int carIndex) { }

	public void RemoveFromRace(int slotIndex) { }

	private void Start() { }

	public void UpdateRaceCarsEarning() { }

}


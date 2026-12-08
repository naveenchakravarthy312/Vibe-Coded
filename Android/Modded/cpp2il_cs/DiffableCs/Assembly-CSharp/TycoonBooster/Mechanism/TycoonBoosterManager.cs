namespace TycoonBooster.Mechanism;

public class TycoonBoosterManager : MonoBehaviour
{
	public static TycoonBoosterManager ins; //Field offset: 0x0
	[HideInInspector]
	public int allPlanesSpeedCurrentLevel; //Field offset: 0x20
	[HideInInspector]
	public int exchangeRateCurrentLevel; //Field offset: 0x24
	[HideInInspector]
	public int offlineEarningCurrentLevel; //Field offset: 0x28

	public TycoonBoosterManager() { }

	public void AddToCurrentLevel(ENUM_tycoonBoosterType type) { }

	private void Awake() { }

	public int CalculateCurrentNeededCarIndex(int currentLevelNum, int firstNeededCarIndex) { }

	public Single[] CalculatePercentage(int currentLevelNum, float increaseValue) { }

	public void LoadCurrentLevelNum() { }

	public void SaveCurrentLevelNum() { }

}


//Type is in global namespace

public class FreeUpgradeManager : MonoBehaviour
{
	public static FreeUpgradeManager ins; //Field offset: 0x0
	public STRUCT_freeUpgradeModel[] freeUpgradeModels; //Field offset: 0x20
	private int maxCanBuyPlaneLevel; //Field offset: 0x28
	private int startLevel; //Field offset: 0x2C
	private int maxEarnedUpgradeTime; //Field offset: 0x30
	private long freeUpgradeInterval; //Field offset: 0x38
	private long lastShowFreeUpgradeTime; //Field offset: 0x40
	private int earnedTime; //Field offset: 0x48
	private int addedLevel; //Field offset: 0x4C

	public FreeUpgradeManager() { }

	private void Awake() { }

	public void ChangeIntervalTime() { }

	public int GetAddedCarLevel() { }

	public void IncreaseEarnedTime() { }

	public void LoadFreeUpgradeData() { }

	public void SaveFreeUpgradeData() { }

	public void SetLastFreeCar() { }

	public bool ShouldShowUpgrade(int carLevel) { }

	private void Start() { }

	public void UpdateLastShowTime() { }

}


//Type is in global namespace

public class BigSaleManager : MonoBehaviour
{
	public static BigSaleManager ins; //Field offset: 0x0
	private int startLevel; //Field offset: 0x20
	private int maxEarnedUpgradeTime; //Field offset: 0x24
	private long freeUpgradeInterval; //Field offset: 0x28
	private long timeInterval; //Field offset: 0x30
	private long lastShowFreeUpgradeTime; //Field offset: 0x38
	private int earnedTime; //Field offset: 0x40
	private int carCount; //Field offset: 0x44

	public BigSaleManager() { }

	private void Awake() { }

	public void ChangeIntervalTime() { }

	public int GetCarCount() { }

	public void IncreaseEarnedTime() { }

	public void LoadFreeUpgradeData() { }

	public void SaveFreeUpgradeData() { }

	public bool ShouldShowBigSale(int carLevel) { }

	public void UpdateLastShowTime() { }

}


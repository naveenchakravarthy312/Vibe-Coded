//Type is in global namespace

public class GameHudManager : MonoBehaviour
{
	public static GameHudManager ins; //Field offset: 0x0
	public ShopGuiController shopGuiController; //Field offset: 0x20
	public OfflineEarningManager offlineEarningManager; //Field offset: 0x28
	public UnlockedCarHudController unlockedCarHudController; //Field offset: 0x30
	public LevelUpHudController levelUpHudController; //Field offset: 0x38
	public BigSaleGuiController freeBigSaleHudManager; //Field offset: 0x40
	public MemberShipGuiController memberShipGuiController; //Field offset: 0x48
	private float screenRatio; //Field offset: 0x50

	public GameHudManager() { }

	private void Awake() { }

	public void CalculateScreenRatio() { }

	public float GetScreenRatio() { }

}


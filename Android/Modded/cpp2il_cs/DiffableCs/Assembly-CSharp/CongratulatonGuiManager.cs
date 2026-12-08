//Type is in global namespace

public class CongratulatonGuiManager : MonoBehaviour
{
	public Image bonusImage; //Field offset: 0x20
	public Image otherShopIcon; //Field offset: 0x28
	public Text bonusText; //Field offset: 0x30
	public Text bonusText2; //Field offset: 0x38
	public Text titleText; //Field offset: 0x40
	public GameObject confirmButton; //Field offset: 0x48
	public GameObject adsButton; //Field offset: 0x50
	public GameObject tapToClose; //Field offset: 0x58
	public GameObject diamondReward; //Field offset: 0x60
	public GameObject bikeImageParticle1; //Field offset: 0x68
	public GameObject bikeImageParticle2; //Field offset: 0x70
	public Sprite[] bonusSprite; //Field offset: 0x78
	public string tempText; //Field offset: 0x80

	public CongratulatonGuiManager() { }

	private void SetAdsButton() { }

	private void SetBikePage(bool bike, ENUM_congratulatonState bonusState) { }

	private void SetConfrimButton() { }

	public void SetCongratulation_FirstCrossInstall() { }

	public void SetCongratulation_RankCongratulation() { }

	public void SetCongratulation_SecondCrossInstall() { }

	public void SetCongratulation_ThirdCrossInstall() { }

	public void SetCongratulaton_OtherShop(Sprite icon, string info) { }

	public void SetCongratulaton_Quest_Coin(int prize) { }

	public void SetCongratulaton_Quest_Diamond(int prize) { }

	public void SetCongratulaton_Quest_Glory(int prize) { }

	public void SetCongratulatonGui_Boosts_24h(string coin) { }

	public void SetCongratulatonGui_Boosts_48h(string coin) { }

	public void SetCongratulatonGui_Boosts_4h(string coin) { }

	public void SetCongratulatonGui_CoinReward(string coin) { }

	public void SetCongratulatonGui_RewardBox(EnumRewardBoxType rewardBoxType) { }

	public void SetCongratulatonGui_x150s() { }

	public void SetCongratulatonGui_x1day() { }

	public void SetCongratulatonGui_x20diamond() { }

	public void SetCongratulatonGui_x2day() { }

	public void SetCongratulatonGui_x3diamond() { }

	public void SetCongratulatonGui_x4car() { }

	public void SetCongratulatonGui_x4h() { }

	public void SetCongratulatonGui_x5earning() { }

	private void SetIcon(bool isOtherShopIcon) { }

}


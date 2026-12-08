//Type is in global namespace

public class SpeedBoosterGuiManager : MonoBehaviour
{
	public static SpeedBoosterGuiManager ins; //Field offset: 0x0
	[Header("GUI Elements")]
	public Text timerText; //Field offset: 0x20
	public Slider slider; //Field offset: 0x28
	public Button buyingWithDiamondButton; //Field offset: 0x30
	public GameObject[] rewardItem; //Field offset: 0x38

	public SpeedBoosterGuiManager() { }

	private void Awake() { }

	private void OnEnable() { }

	public void SetRewardGiftCoin() { }

	public void SetRewardItems() { }

	public void SetTimerTextAndSlider(int remainingTime) { }

}


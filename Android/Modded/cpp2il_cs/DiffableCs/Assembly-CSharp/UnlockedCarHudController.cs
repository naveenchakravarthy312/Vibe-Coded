//Type is in global namespace

public class UnlockedCarHudController : MonoBehaviour
{
	public Text carName; //Field offset: 0x20
	public Text carEarningText; //Field offset: 0x28
	public Image newCarImg; //Field offset: 0x30
	public Slider speedSlider; //Field offset: 0x38
	public Slider EarningsSlider; //Field offset: 0x40
	public Image lOldCar; //Field offset: 0x48
	public Image rOldCar; //Field offset: 0x50
	public Image nextCarImg; //Field offset: 0x58
	public GameObject nextCarPack; //Field offset: 0x60

	public UnlockedCarHudController() { }

	public void PlaySoundFx() { }

	public void SetUnlocedCarPage(int carIndex) { }

	private void Start() { }

}


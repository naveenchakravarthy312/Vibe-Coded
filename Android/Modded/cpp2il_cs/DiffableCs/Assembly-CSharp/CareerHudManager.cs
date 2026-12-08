//Type is in global namespace

public class CareerHudManager : MonoBehaviour
{
	public static CareerHudManager ins; //Field offset: 0x0
	[Header("Stats")]
	public Image profile; //Field offset: 0x20
	public Image flag; //Field offset: 0x28
	public Text countryName; //Field offset: 0x30
	public Text userName; //Field offset: 0x38
	public Text level; //Field offset: 0x40
	public Text earningPerSec; //Field offset: 0x48
	public Text totalEarning; //Field offset: 0x50
	public Text rank; //Field offset: 0x58
	[Header("Equipments")]
	public Text lastDiscountText; //Field offset: 0x60
	public Text discountInfoText; //Field offset: 0x68
	public Text earningInfoText; //Field offset: 0x70
	public GameObject earningsBack; //Field offset: 0x78
	public GameObject discountBack; //Field offset: 0x80
	[Header("Navigation Images")]
	public Image StatsNavBackground; //Field offset: 0x88
	public Image GloryNavBackground; //Field offset: 0x90
	public Image SettingNavBackgorund; //Field offset: 0x98
	public Image statsBackTitle; //Field offset: 0xA0
	public Image gloryBackTitle; //Field offset: 0xA8
	public Image settingBackTitle; //Field offset: 0xB0
	public Text stateTitle; //Field offset: 0xB8
	public Text gloryTitle; //Field offset: 0xC0
	public Text settingTitle; //Field offset: 0xC8
	[Header("windows")]
	public GameObject stats; //Field offset: 0xD0
	public GameObject glory; //Field offset: 0xD8
	public GameObject setting; //Field offset: 0xE0
	[Header("Sound Setting")]
	public Animator musicSlider; //Field offset: 0xE8
	public Animator soundSlider; //Field offset: 0xF0
	[Header("Contact Us")]
	public Text userId; //Field offset: 0xF8
	[Header("Google Play")]
	public Text googleButtonText; //Field offset: 0x100
	public GameObject GooglePlaySignIn; //Field offset: 0x108
	[Header("Game Center")]
	public Text gameCenterButtonText; //Field offset: 0x110
	public GameObject GameCenterSignIn; //Field offset: 0x118
	[Header("Other Things")]
	public string Type; //Field offset: 0x120
	public Text facebookLogintxt; //Field offset: 0x128
	private int clickedApplovinDebug; //Field offset: 0x130

	public CareerHudManager() { }

	private void Awake() { }

	public void ChangeMusicState() { }

	public void ChangeProfileFlag(Sprite picture, int id) { }

	public void ChangeProfilePicture(Sprite picture, int id) { }

	public void ChangeSoundState() { }

	public void ChangeUsername() { }

	public void CloseAll() { }

	public void DarkeningAllNavBackgrounds() { }

	private void OnEnable() { }

	public void OpenGlory() { }

	public void OpenSetting() { }

	public void OpenStats() { }

	public void SetCountryName() { }

	public void SetProfileFlag() { }

	public void SetProfileImage() { }

	private void Start() { }

	public void ToggleApplovinDebuger() { }

	private void UpdateStatsInfo() { }

	public void WhiteningGloryNavBackground() { }

	public void WhiteningSettingNavBackground() { }

	public void WhiteningStatsNavBackground() { }

}


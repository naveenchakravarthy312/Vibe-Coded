namespace DiamondShop.Special;

public class SpecialOfferManager : MonoBehaviour
{
	public static SpecialOfferManager ins; //Field offset: 0x0
	public GameObject specialOfferTitle; //Field offset: 0x20
	public GameObject specialOfferBox; //Field offset: 0x28
	public GameObject specialPrefab; //Field offset: 0x30
	public Transform items; //Field offset: 0x38
	public SpecialOfferResult specialOfferResult; //Field offset: 0x40
	private bool started; //Field offset: 0x48
	private int specialStartLevel; //Field offset: 0x4C
	private bool resultLoaded; //Field offset: 0x50
	public Text freeCount; //Field offset: 0x58
	public Text freeTimer; //Field offset: 0x60
	public Sprite[] specialSprites; //Field offset: 0x68
	public String[] specialDetails; //Field offset: 0x70
	public Text specialTimer; //Field offset: 0x78
	public Text specialDiscount; //Field offset: 0x80
	public Text specialPrice; //Field offset: 0x88
	public Button specialOfferButton; //Field offset: 0x90
	public Button freeDiamondButton; //Field offset: 0x98
	public int enableTime; //Field offset: 0xA0
	public int disableTime; //Field offset: 0xA4
	public int timestamp; //Field offset: 0xA8
	public float specialTimeCounter; //Field offset: 0xAC
	public GameObject oldPriceEvent; //Field offset: 0xB0
	public GameObject newPriceEvent; //Field offset: 0xB8
	public GameObject price; //Field offset: 0xC0
	public GameObject lineEvent; //Field offset: 0xC8
	public GameObject discount; //Field offset: 0xD0
	public GameObject badge; //Field offset: 0xD8
	public GameObject specialClone; //Field offset: 0xE0
	[SerializeField]
	private GameObject particle1; //Field offset: 0xE8
	[SerializeField]
	private GameObject particle2; //Field offset: 0xF0

	public SpecialOfferManager() { }

	private void Awake() { }

	private void CheckEvent() { }

	public void ClaimFreeDiamonds() { }

	private string ConvertTimeToString(int time) { }

	private void CountDown() { }

	public void DisableSpecialButton() { }

	public void EnableFreeButton() { }

	private void FillSpecialOffer() { }

	public void GetSpecialDataFromServer() { }

	public void GiveSpecialPrize() { }

	public void OnClickedBuy() { }

	private void OnDisable() { }

	private void OnEnable() { }

	private int UnixTimestamp() { }

	private void Update() { }

}


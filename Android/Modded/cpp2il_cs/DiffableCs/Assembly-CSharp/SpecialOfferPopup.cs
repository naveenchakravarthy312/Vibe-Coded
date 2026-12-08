//Type is in global namespace

public class SpecialOfferPopup : MonoBehaviour
{
	private static String[] prices; //Field offset: 0x0
	private static String[] eventPrices; //Field offset: 0x8
	private static int offerIndex; //Field offset: 0x10
	private static int offerPackIndex; //Field offset: 0x14
	[SerializeField]
	private GameObject charactersParent; //Field offset: 0x20
	[SerializeField]
	private GameObject warningMsg; //Field offset: 0x28
	[SerializeField]
	private GameObject light1; //Field offset: 0x30
	[SerializeField]
	private GameObject light2; //Field offset: 0x38
	[SerializeField]
	private Text priceText; //Field offset: 0x40
	[SerializeField]
	private Text planeLevelText; //Field offset: 0x48
	[SerializeField]
	private Text gemText; //Field offset: 0x50
	[SerializeField]
	private Text speedText; //Field offset: 0x58
	[SerializeField]
	private Text ultimateBoxText; //Field offset: 0x60
	[SerializeField]
	private Image plane; //Field offset: 0x68
	[SerializeField]
	private Image planeOutline; //Field offset: 0x70
	[SerializeField]
	private Image planeIcon; //Field offset: 0x78
	[SerializeField]
	private Image planeIconOutline; //Field offset: 0x80
	[SerializeField]
	private Image bgImage; //Field offset: 0x88
	[SerializeField]
	private Image bannerImage; //Field offset: 0x90
	[SerializeField]
	private NewOneTimeOfferTriple offers; //Field offset: 0x98
	[SerializeField]
	private Transform lightPosRepo; //Field offset: 0xA0
	[SerializeField]
	public GameObject badge; //Field offset: 0xA8
	[SerializeField]
	public GameObject buyButton; //Field offset: 0xB0
	[SerializeField]
	public GameObject eventBuyButton; //Field offset: 0xB8
	[SerializeField]
	public Text eventOldPrice; //Field offset: 0xC0
	[SerializeField]
	public Text eventPrice; //Field offset: 0xC8
	private NewOneTimeOfferManager _newOneTimeOfferManager; //Field offset: 0xD0

	private static SpecialOfferPopup() { }

	public SpecialOfferPopup() { }

	public void BuyItem() { }

	public void ClosePopup() { }

	public void CloseWarning() { }

	public void OpenWarning() { }

	private void Start() { }

	private void UpdateElements() { }

}


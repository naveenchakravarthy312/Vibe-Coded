//Type is in global namespace

public class UfoGuiManager : MonoBehaviour
{
	public static UfoGuiManager ins; //Field offset: 0x0
	public Image bonus; //Field offset: 0x20
	public Text bonusText; //Field offset: 0x28
	public Text broochText; //Field offset: 0x30
	public Text offerDiamondText; //Field offset: 0x38
	public Text offerPriceText; //Field offset: 0x40
	public GameObject[] bonusImage; //Field offset: 0x48
	public bool vsOffer; //Field offset: 0x50
	public RectTransform freeButton; //Field offset: 0x58

	public UfoGuiManager() { }

	private void Awake() { }

	public void CloseUfoPage() { }

	public void DestroyPage() { }

	public void DiamondButton() { }

	public void OfferButton() { }

	public void SetBonus_x5Earning() { }

	public void SetBonusGui_x4Car() { }

	private void Start() { }

	public void VideoButton() { }

}


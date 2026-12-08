//Type is in global namespace

public class DiamondShopHudManager : MonoBehaviour
{
	public static DiamondShopHudManager ins; //Field offset: 0x0
	public GameObject diamondShop; //Field offset: 0x20
	public GameObject memberShipButton; //Field offset: 0x28
	public GameObject warningMsg; //Field offset: 0x30
	public GameObject[] offItems; //Field offset: 0x38
	public Text[] diamondCount; //Field offset: 0x40
	public Text[] price; //Field offset: 0x48
	public Text expirationDate; //Field offset: 0x50
	public Text timeWarpDays; //Field offset: 0x58
	private int hour; //Field offset: 0x60
	private int min; //Field offset: 0x64
	private int sec; //Field offset: 0x68

	public void _180DiamondButton() { }

	public void _2550DiamondButton() { }

	public void _30DiamondButton() { }

	public void _420DiamondButton() { }

	public void _5700DiamondButton() { }

	public void _960DiamondButton() { }

	public DiamondShopHudManager() { }

	private void Awake() { }

	public void FillDiamondShop() { }

	public void GetLimitedOfferButton() { }

	public void MemberShipButton() { }

	public void OnClickedBuy(int ShopItem) { }

	private void OnEnable() { }

	public void SetExpierdTime(string time) { }

}


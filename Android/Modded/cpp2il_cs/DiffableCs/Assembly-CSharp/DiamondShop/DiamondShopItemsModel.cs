namespace DiamondShop;

public class DiamondShopItemsModel : MonoBehaviour
{
	public Text id; //Field offset: 0x20
	public Text price; //Field offset: 0x28
	public Text newprice; //Field offset: 0x30
	public Text discount; //Field offset: 0x38
	public Text diamondCount; //Field offset: 0x40
	public Image itemSprite; //Field offset: 0x48

	public DiamondShopItemsModel() { }

}


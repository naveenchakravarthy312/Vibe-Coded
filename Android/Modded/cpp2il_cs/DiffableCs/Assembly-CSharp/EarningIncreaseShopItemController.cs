//Type is in global namespace

public class EarningIncreaseShopItemController : MonoBehaviour, IOtherShopItemController
{
	private int itemIndex; //Field offset: 0x20
	private STRUCT_shopItemProps item; //Field offset: 0x28
	public Text title; //Field offset: 0x58
	public Text price; //Field offset: 0x60
	public Text descripiton; //Field offset: 0x68
	public Image img; //Field offset: 0x70
	public Button buyButton; //Field offset: 0x78
	public GameObject goldImageOnButton; //Field offset: 0x80
	public CanvasGroup buyItem; //Field offset: 0x88

	public EarningIncreaseShopItemController() { }

	public override RectTransform ButtonPosition() { }

	public override void BuyThisItem() { }

	public override bool GetIsOwned() { }

	public override Transform GetTransform() { }

	public override void Init(int index, string type, ENUM_OtherShopItemType itemType) { }

	public override void SetAsLocked() { }

	public override void SetAsOwned() { }

	public override void SetButtonStatus() { }

	public override void SetButtonUnlocked() { }

	public override void SetImage() { }

}


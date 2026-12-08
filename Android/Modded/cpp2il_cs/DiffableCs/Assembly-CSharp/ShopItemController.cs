//Type is in global namespace

public class ShopItemController : MonoBehaviour, IScrollCell
{
	public Text carName; //Field offset: 0x20
	public Image image; //Field offset: 0x28
	public Image buttonImage; //Field offset: 0x30
	public Image buttonLockedCar; //Field offset: 0x38
	public Text latestCost; //Field offset: 0x40
	public Text lockedCarIndex; //Field offset: 0x48
	public Text earningPerSecond; //Field offset: 0x50
	public Button BuyButton; //Field offset: 0x58
	public GameObject DiscountBrooch; //Field offset: 0x60
	public Text DiscountBroochText; //Field offset: 0x68
	public GameObject carShadowSprite; //Field offset: 0x70
	public double latestCostDouble; //Field offset: 0x78
	public int carDiamondCast; //Field offset: 0x80
	public int carIndex; //Field offset: 0x84
	public ENUM_itemState _enumItemState; //Field offset: 0x88
	private bool isAdsButton; //Field offset: 0x8C
	public Sprite coinSprite; //Field offset: 0x90
	public Sprite diamondSprite; //Field offset: 0x98
	public Sprite lockedSprite; //Field offset: 0xA0
	public Sprite watchAdSprite; //Field offset: 0xA8
	public Sprite CarShadow; //Field offset: 0xB0
	public Sprite BikeShadow; //Field offset: 0xB8

	public ShopItemController() { }

	[CompilerGenerated]
	private void <BuyCar>b__24_0(bool callBack) { }

	public void BuyCar(bool isFreeUpgrade) { }

	private void ChangeAdsToIntractiable() { }

	public void GiveReward() { }

	public void HideDiscountBrooch() { }

	public void SetAndShowDiscountBrooch(int disocuntValue) { }

	public void SetThisItem(int carIndex, string name, Sprite img, string earning, double latestCost, int diamondCost, ENUM_itemState enumItemState) { }

	public void UpdateCarCostAfterBuying() { }

}


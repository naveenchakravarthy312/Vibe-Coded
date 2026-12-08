//Type is in global namespace

public class ShopManager : MonoBehaviour
{
	public static ShopManager ins; //Field offset: 0x0
	private List<ShopItemController> shopItemControllers; //Field offset: 0x20
	private bool adsAvaiable; //Field offset: 0x28
	private int adsAvaiableTime; //Field offset: 0x2C
	private int giftCarId; //Field offset: 0x30
	private int giftCount; //Field offset: 0x34

	public ShopManager() { }

	public void ActiveShowAds() { }

	public void AddToBuyableButtons(ShopItemController item) { }

	private void Awake() { }

	public double CalculateCarPrice(double initialCost, int beingBought) { }

	public void ClearShopItemList() { }

	public void DeactiveShowAds() { }

	public int GetGiftCarCount() { }

	public int GetGiftCarId() { }

	public ShopItemController GetShopItemByCarIndex(int carIndex) { }

	public bool GetShowAdsState() { }

	private void LoadBigOfferCar() { }

	public void SetBigOfferCar(int carId, int count) { }

	public void SetLastShowAdTime() { }

	public bool ShowAdsTimer() { }

	private void Start() { }

	public void UpdateCarBuyablePossibility() { }

	public void UpdateCarPrices() { }

	public void UpdateDiscountBrooch() { }

}


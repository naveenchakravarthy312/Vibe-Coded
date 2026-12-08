//Type is in global namespace

public class OthersShopManager : MonoBehaviour
{
	public static OthersShopManager ins; //Field offset: 0x0
	public List<IOtherShopItemController> earningIncreaseItemsControllers; //Field offset: 0x20
	public List<IOtherShopItemController> discountItemControllers; //Field offset: 0x28
	public GameObject discountShopItemPrefab; //Field offset: 0x30
	public GameObject earningIncreaseShopItemPrefab; //Field offset: 0x38
	public GameObject shopContent; //Field offset: 0x40
	private bool isListesLoaded; //Field offset: 0x48
	public string disType; //Field offset: 0x50
	public string earnType; //Field offset: 0x58

	public OthersShopManager() { }

	private void Awake() { }

	public void FillShopWithItems() { }

	public IOtherShopItemController GetItemByIndex(int index, ENUM_OtherShopItemType itemType) { }

	private void OnEnable() { }

	private void Start() { }

	public void UpdateBuyingPossibility() { }

}


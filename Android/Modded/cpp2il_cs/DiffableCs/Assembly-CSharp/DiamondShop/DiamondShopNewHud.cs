namespace DiamondShop;

public class DiamondShopNewHud : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass20_0
	{
		public GameObject itemClone; //Field offset: 0x10
		public DiamondShopNewHud <>4__this; //Field offset: 0x18

		public <>c__DisplayClass20_0() { }

		internal void <LoadDiamondShopItems>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass21_0
	{
		public DiamondShopItemsModel item; //Field offset: 0x10
		public DiamondShopNewHud <>4__this; //Field offset: 0x18

		public <>c__DisplayClass21_0() { }

		internal void <FeedDiamondShopItems>b__0() { }

	}

	public static DiamondShopNewHud ins; //Field offset: 0x0
	public GameObject diamondShop; //Field offset: 0x20
	public GameObject memberShipButton; //Field offset: 0x28
	public GameObject warningMsg; //Field offset: 0x30
	public GameObject itemsPrefab; //Field offset: 0x38
	public GameObject itemsPrefabEvent; //Field offset: 0x40
	public Transform parentOfItems; //Field offset: 0x48
	public String[] eventPrices; //Field offset: 0x50
	public Sprite[] diamondShopSprites; //Field offset: 0x58
	public Single[] diamondShopSpritesScale; //Field offset: 0x60
	public int skuId; //Field offset: 0x68
	public DiamondShopResult result; //Field offset: 0x70
	public List<String> diamondShopSku; //Field offset: 0x78
	private bool itemsLoaded; //Field offset: 0x80
	public bool Isloaded; //Field offset: 0x81

	public DiamondShopNewHud() { }

	private void Awake() { }

	private void FeedDiamondShopItems(DiamondShopResult result) { }

	public void FillDiamondShop() { }

	public void GiveDiamondPrizes(string sku) { }

	private DiamondShopResult LoadDefaultSkus() { }

	private void LoadDiamondShopItems(DiamondShopResult result) { }

	public void MemberShipButton() { }

	public void OnClickedBuy(int id) { }

	private void OnEnable() { }

	public void ShowDiamondShopItems() { }

	private void Start() { }

}


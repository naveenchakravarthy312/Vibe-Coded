//Type is in global namespace

public class StoreManager : MonoBehaviour
{
	public static StoreManager ins; //Field offset: 0x0
	[Header("For Amazon use GooglePlay store and this flag.")]
	public bool amazonAppStore; //Field offset: 0x20
	public ENUM_Store store; //Field offset: 0x24
	public GameObject googlePlayObject; //Field offset: 0x28
	public GameObject appstorObject; //Field offset: 0x30

	public StoreManager() { }

	private void Awake() { }

	public void BuyItem(string sku) { }

	public void Get180Diamond() { }

	public void Get2550Diamond() { }

	public void Get30Diamond() { }

	public void Get420Diamond() { }

	public void Get5700Diamond() { }

	public void Get960Diamond() { }

	public void GetLimitedOffer() { }

	public void GetMemberShip() { }

	public void GetSpecialOffer() { }

	public void InitializeIap() { }

	public bool IsAmazonAppStore() { }

	private void Start() { }

}


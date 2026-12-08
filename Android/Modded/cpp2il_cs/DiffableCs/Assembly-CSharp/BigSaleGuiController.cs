//Type is in global namespace

public class BigSaleGuiController : MonoBehaviour
{
	private const int bigSaleDiamondCount = 3; //Field offset: 0x0
	private bool IsInShop; //Field offset: 0x20
	private int CarIndex; //Field offset: 0x24
	public Image carImage; //Field offset: 0x28
	public Text carName; //Field offset: 0x30
	public Text message; //Field offset: 0x38
	public Text broochText; //Field offset: 0x40

	public BigSaleGuiController() { }

	[CompilerGenerated]
	private void <PurchaseByAd>b__9_0(bool callBack) { }

	private void GiveReward() { }

	public void NotPurchase() { }

	public void PurchaseByAd() { }

	public void PurchaseByDiamond() { }

	public void SetBigSaleWindow(int carIndex, bool isInShop) { }

}


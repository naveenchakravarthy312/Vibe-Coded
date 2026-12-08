namespace Shop.Others;

public interface IOtherShopItemController
{

	public RectTransform ButtonPosition() { }

	public void BuyThisItem() { }

	public bool GetIsOwned() { }

	public Transform GetTransform() { }

	public void Init(int itemIndex, string type, ENUM_OtherShopItemType itemType) { }

	public void SetAsLocked() { }

	public void SetAsOwned() { }

	public void SetButtonStatus() { }

	public void SetButtonUnlocked() { }

	public void SetImage() { }

}


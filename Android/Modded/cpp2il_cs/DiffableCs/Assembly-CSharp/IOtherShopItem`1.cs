//Type is in global namespace

public interface IOtherShopItem
{

	public STRUCT_shopItemProps[] items
	{
		 get { } //Length: 0
		 set { } //Length: 0
	}

	public enumType lastIsOwnedIndex
	{
		 get { } //Length: 0
		 set { } //Length: 0
	}

	public STRUCT_shopItemProps[] get_items() { }

	public enumType get_lastIsOwnedIndex() { }

	public STRUCT_shopItemProps[] GetAllItems() { }

	public STRUCT_shopItemProps GetCurrenItem() { }

	public STRUCT_shopItemProps GetItemByIndex(int index) { }

	public enumType GetLastIsOwnedIndex() { }

	public void LoadFromJson() { }

	public void OwnItem(enumType itemType) { }

	public void set_items(STRUCT_shopItemProps[] value) { }

	public void set_lastIsOwnedIndex(enumType value) { }

}


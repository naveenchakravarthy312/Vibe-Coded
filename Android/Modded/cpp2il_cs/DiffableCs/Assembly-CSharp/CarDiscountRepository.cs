//Type is in global namespace

public class CarDiscountRepository : MonoBehaviour, IOtherShopItem<ENUM_carDiscount>
{
	public static CarDiscountRepository ins; //Field offset: 0x0
	[CompilerGenerated]
	private STRUCT_shopItemProps[] <items>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	private ENUM_carDiscount <lastIsOwnedIndex>k__BackingField; //Field offset: 0x28
	public Sprite[] discountSprite; //Field offset: 0x30
	public string assetsUrl; //Field offset: 0x38

	public override STRUCT_shopItemProps[] items
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public override ENUM_carDiscount lastIsOwnedIndex
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public CarDiscountRepository() { }

	private void Awake() { }

	[CompilerGenerated]
	public override STRUCT_shopItemProps[] get_items() { }

	[CompilerGenerated]
	public override ENUM_carDiscount get_lastIsOwnedIndex() { }

	public override STRUCT_shopItemProps[] GetAllItems() { }

	public override STRUCT_shopItemProps GetCurrenItem() { }

	public override STRUCT_shopItemProps GetItemByIndex(int index) { }

	public override ENUM_carDiscount GetLastIsOwnedIndex() { }

	public override void LoadFromJson() { }

	public void LoadLastIsOwnedCarDiscount() { }

	public override void OwnItem(ENUM_carDiscount itemIndex) { }

	public void SaveLastIsOwnedCarDiscount() { }

	[CompilerGenerated]
	public override void set_items(STRUCT_shopItemProps[] value) { }

	[CompilerGenerated]
	public override void set_lastIsOwnedIndex(ENUM_carDiscount value) { }

}


//Type is in global namespace

public class RaceEarningIncreaseRepository : MonoBehaviour, IOtherShopItem<ENUM_raceEarningPercentages>
{
	public static RaceEarningIncreaseRepository ins; //Field offset: 0x0
	[CompilerGenerated]
	private ENUM_raceEarningPercentages <lastIsOwnedIndex>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	private STRUCT_shopItemProps[] <items>k__BackingField; //Field offset: 0x28
	public Sprite[] earningSprite; //Field offset: 0x30
	public string assetUrl; //Field offset: 0x38

	public override STRUCT_shopItemProps[] items
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public override ENUM_raceEarningPercentages lastIsOwnedIndex
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public RaceEarningIncreaseRepository() { }

	private void Awake() { }

	[CompilerGenerated]
	public override STRUCT_shopItemProps[] get_items() { }

	[CompilerGenerated]
	public override ENUM_raceEarningPercentages get_lastIsOwnedIndex() { }

	public override STRUCT_shopItemProps[] GetAllItems() { }

	public override STRUCT_shopItemProps GetCurrenItem() { }

	public override STRUCT_shopItemProps GetItemByIndex(int index) { }

	public override ENUM_raceEarningPercentages GetLastIsOwnedIndex() { }

	public override void LoadFromJson() { }

	public void LoadLastIsOwnedearningIncreasement() { }

	public override void OwnItem(ENUM_raceEarningPercentages itemIndex) { }

	public void SaveLastIsOwnedEarningIncreasement() { }

	[CompilerGenerated]
	public override void set_items(STRUCT_shopItemProps[] value) { }

	[CompilerGenerated]
	public override void set_lastIsOwnedIndex(ENUM_raceEarningPercentages value) { }

}


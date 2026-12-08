namespace DiamondShop.Special;

public class SpecialItems
{
	public string sku; //Field offset: 0x10
	public string discount; //Field offset: 0x18
	public string price; //Field offset: 0x20
	public int timer; //Field offset: 0x28
	public string store; //Field offset: 0x30
	public int diamond_count; //Field offset: 0x38
	public List<ResultBundle> bundle; //Field offset: 0x40

	public SpecialItems() { }

}


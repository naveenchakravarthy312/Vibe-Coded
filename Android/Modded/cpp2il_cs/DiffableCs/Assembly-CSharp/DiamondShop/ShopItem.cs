namespace DiamondShop;

public class ShopItem
{
	public int count; //Field offset: 0x10
	public string discount; //Field offset: 0x18
	public string price; //Field offset: 0x20
	public string oldprice; //Field offset: 0x28
	public string type; //Field offset: 0x30
	public string sku; //Field offset: 0x38
	public string store; //Field offset: 0x40

	public ShopItem() { }

}


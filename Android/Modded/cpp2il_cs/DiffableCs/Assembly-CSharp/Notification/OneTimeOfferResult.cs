namespace Notification;

public class OneTimeOfferResult
{
	public int diamond_count; //Field offset: 0x10
	public string price; //Field offset: 0x18
	public string discount; //Field offset: 0x20
	public string sku; //Field offset: 0x28
	public string store; //Field offset: 0x30
	public List<ResultBundle> bundle; //Field offset: 0x38

	public OneTimeOfferResult() { }

}


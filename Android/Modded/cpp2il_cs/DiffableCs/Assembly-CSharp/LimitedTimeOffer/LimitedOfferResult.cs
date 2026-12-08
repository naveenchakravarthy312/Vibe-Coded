namespace LimitedTimeOffer;

public class LimitedOfferResult
{
	public int diamond_count; //Field offset: 0x10
	public int duration; //Field offset: 0x14
	public int activation_timer; //Field offset: 0x18
	public string price; //Field offset: 0x20
	public string discount; //Field offset: 0x28
	public string sku; //Field offset: 0x30
	public string store; //Field offset: 0x38
	public List<ResultBundle> bundle; //Field offset: 0x40

	public LimitedOfferResult() { }

}


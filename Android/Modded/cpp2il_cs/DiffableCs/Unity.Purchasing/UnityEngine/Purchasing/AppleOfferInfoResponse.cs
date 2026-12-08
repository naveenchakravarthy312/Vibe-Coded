namespace UnityEngine.Purchasing;

internal struct AppleOfferInfoResponse
{
	public string paymentMode; //Field offset: 0x0
	public Nullable<Decimal> price; //Field offset: 0x8
	public string displayPrice; //Field offset: 0x20
	public string periodUnit; //Field offset: 0x28
	public Nullable<Int64> periodValue; //Field offset: 0x30
	public Nullable<Int64> periodCount; //Field offset: 0x40
	public string type; //Field offset: 0x50
	public string id; //Field offset: 0x58

}


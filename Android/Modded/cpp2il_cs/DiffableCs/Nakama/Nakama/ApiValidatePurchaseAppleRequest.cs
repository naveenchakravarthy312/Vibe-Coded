namespace Nakama;

internal class ApiValidatePurchaseAppleRequest : IApiValidatePurchaseAppleRequest
{
	[CompilerGenerated]
	private string <Receipt>k__BackingField; //Field offset: 0x10

	[DataMember(Name = "receipt")]
	[Preserve]
	public override string Receipt
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public ApiValidatePurchaseAppleRequest() { }

	[CompilerGenerated]
	public override string get_Receipt() { }

	[CompilerGenerated]
	public void set_Receipt(string value) { }

	public virtual string ToString() { }

}


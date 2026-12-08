namespace Nakama;

internal class ApiValidatedPurchase : IApiValidatedPurchase
{
	[CompilerGenerated]
	private string <CreateTime>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	private ValidatedPurchaseEnvironment <_environment>k__BackingField; //Field offset: 0x18
	[CompilerGenerated]
	private string <ProductId>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	private string <ProviderResponse>k__BackingField; //Field offset: 0x28
	[CompilerGenerated]
	private string <PurchaseTime>k__BackingField; //Field offset: 0x30
	[CompilerGenerated]
	private ValidatedPurchaseStore <_store>k__BackingField; //Field offset: 0x38
	[CompilerGenerated]
	private string <TransactionId>k__BackingField; //Field offset: 0x40
	[CompilerGenerated]
	private string <UpdateTime>k__BackingField; //Field offset: 0x48

	[DataMember(Name = "environment")]
	[Preserve]
	public ValidatedPurchaseEnvironment _environment
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	[DataMember(Name = "store")]
	[Preserve]
	public ValidatedPurchaseStore _store
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	[DataMember(Name = "create_time")]
	[Preserve]
	public override string CreateTime
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public override ValidatedPurchaseEnvironment Environment
	{
		 get { } //Length: 8
	}

	[DataMember(Name = "product_id")]
	[Preserve]
	public override string ProductId
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	[DataMember(Name = "provider_response")]
	[Preserve]
	public override string ProviderResponse
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	[DataMember(Name = "purchase_time")]
	[Preserve]
	public override string PurchaseTime
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public override ValidatedPurchaseStore Store
	{
		 get { } //Length: 8
	}

	[DataMember(Name = "transaction_id")]
	[Preserve]
	public override string TransactionId
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	[DataMember(Name = "update_time")]
	[Preserve]
	public override string UpdateTime
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public ApiValidatedPurchase() { }

	[CompilerGenerated]
	public ValidatedPurchaseEnvironment get__environment() { }

	[CompilerGenerated]
	public ValidatedPurchaseStore get__store() { }

	[CompilerGenerated]
	public override string get_CreateTime() { }

	public override ValidatedPurchaseEnvironment get_Environment() { }

	[CompilerGenerated]
	public override string get_ProductId() { }

	[CompilerGenerated]
	public override string get_ProviderResponse() { }

	[CompilerGenerated]
	public override string get_PurchaseTime() { }

	public override ValidatedPurchaseStore get_Store() { }

	[CompilerGenerated]
	public override string get_TransactionId() { }

	[CompilerGenerated]
	public override string get_UpdateTime() { }

	[CompilerGenerated]
	public void set__environment(ValidatedPurchaseEnvironment value) { }

	[CompilerGenerated]
	public void set__store(ValidatedPurchaseStore value) { }

	[CompilerGenerated]
	public void set_CreateTime(string value) { }

	[CompilerGenerated]
	public void set_ProductId(string value) { }

	[CompilerGenerated]
	public void set_ProviderResponse(string value) { }

	[CompilerGenerated]
	public void set_PurchaseTime(string value) { }

	[CompilerGenerated]
	public void set_TransactionId(string value) { }

	[CompilerGenerated]
	public void set_UpdateTime(string value) { }

	public virtual string ToString() { }

}


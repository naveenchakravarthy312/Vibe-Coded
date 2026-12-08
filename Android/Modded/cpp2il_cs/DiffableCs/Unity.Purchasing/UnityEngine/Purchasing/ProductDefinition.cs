namespace UnityEngine.Purchasing;

[Nullable(0)]
[NullableContext(1)]
public class ProductDefinition
{
	[CompilerGenerated]
	private string <id>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	private string <storeSpecificId>k__BackingField; //Field offset: 0x18
	[CompilerGenerated]
	private ProductType <type>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	private bool <enabled>k__BackingField; //Field offset: 0x24
	private readonly List<PayoutDefinition> m_Payouts; //Field offset: 0x28

	public private bool enabled
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private string id
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	[Nullable(2)]
	public PayoutDefinition payout
	{
		[NullableContext(2)]
		 get { } //Length: 124
	}

	public IEnumerable<PayoutDefinition> payouts
	{
		 get { } //Length: 8
	}

	public internal string storeSpecificId
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		internal set { } //Length: 8
	}

	public private ProductType type
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public ProductDefinition(string id, string storeSpecificId, ProductType type) { }

	public ProductDefinition(string id, string storeSpecificId, ProductType type, bool enabled) { }

	public ProductDefinition(string id, string storeSpecificId, ProductType type, bool enabled, PayoutDefinition payout) { }

	public ProductDefinition(string id, ProductType type, bool enabled, PayoutDefinition payout) { }

	public ProductDefinition(string id, string storeSpecificId, ProductType type, bool enabled, IEnumerable<PayoutDefinition> payouts) { }

	public ProductDefinition(string id, ProductType type) { }

	[NullableContext(2)]
	public virtual bool Equals(object obj) { }

	[CompilerGenerated]
	public bool get_enabled() { }

	[CompilerGenerated]
	public string get_id() { }

	[NullableContext(2)]
	public PayoutDefinition get_payout() { }

	public IEnumerable<PayoutDefinition> get_payouts() { }

	[CompilerGenerated]
	public string get_storeSpecificId() { }

	[CompilerGenerated]
	public ProductType get_type() { }

	public virtual int GetHashCode() { }

	[CompilerGenerated]
	private void set_enabled(bool value) { }

	[CompilerGenerated]
	private void set_id(string value) { }

	[CompilerGenerated]
	internal void set_storeSpecificId(string value) { }

	[CompilerGenerated]
	private void set_type(ProductType value) { }

	internal void SetPayouts(IEnumerable<PayoutDefinition> newPayouts) { }

	public virtual string ToString() { }

}


namespace CloudOnce.Internal;

public class SyncableCurrency : IJsonConvertible, IJsonSerializable, IJsonDeserializable
{
	private const string oldAliasCurrencyID = "cID"; //Field offset: 0x0
	private const string oldAliasCurrencyData = "cData"; //Field offset: 0x0
	private const string aliasCurrencyID = "i"; //Field offset: 0x0
	private const string aliasCurrencyData = "d"; //Field offset: 0x0
	private Dictionary<String, CurrencyValue> deviceCurrencyValues; //Field offset: 0x10
	[CompilerGenerated]
	private string <CurrencyID>k__BackingField; //Field offset: 0x18

	public private string CurrencyID
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public Dictionary<String, CurrencyValue> DeviceCurrencyValues
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public SyncableCurrency(string currencyID) { }

	public SyncableCurrency(JSONObject jsonSerializedCurrency) { }

	public override void FromJSONObject(JSONObject jsonObject) { }

	[CompilerGenerated]
	public string get_CurrencyID() { }

	public Dictionary<String, CurrencyValue> get_DeviceCurrencyValues() { }

	public bool MergeWith(SyncableCurrency otherData) { }

	public void ResetCurrency() { }

	[CompilerGenerated]
	private void set_CurrencyID(string value) { }

	public void set_DeviceCurrencyValues(Dictionary<String, CurrencyValue> value) { }

	public override JSONObject ToJSONObject() { }

}


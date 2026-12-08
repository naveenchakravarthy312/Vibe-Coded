namespace CloudOnce.Internal;

public class CurrencyValue : IJsonConvertible, IJsonSerializable, IJsonDeserializable
{
	private const string oldAliasAdditions = "cdAdd"; //Field offset: 0x0
	private const string oldAliasSubtractions = "cdSub"; //Field offset: 0x0
	private const string aliasAdditions = "a"; //Field offset: 0x0
	private const string aliasSubtractions = "s"; //Field offset: 0x0
	[CompilerGenerated]
	private float <Additions>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	private float <Subtractions>k__BackingField; //Field offset: 0x14

	public float Additions
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public float Subtractions
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public float Value
	{
		 get { } //Length: 12
		 set { } //Length: 44
	}

	public CurrencyValue() { }

	public CurrencyValue(float additions, float subtractions) { }

	public CurrencyValue(float value) { }

	public CurrencyValue(JSONObject jsonObject) { }

	public override void FromJSONObject(JSONObject jsonObject) { }

	[CompilerGenerated]
	public float get_Additions() { }

	[CompilerGenerated]
	public float get_Subtractions() { }

	public float get_Value() { }

	[CompilerGenerated]
	public void set_Additions(float value) { }

	[CompilerGenerated]
	public void set_Subtractions(float value) { }

	public void set_Value(float value) { }

	public override JSONObject ToJSONObject() { }

}


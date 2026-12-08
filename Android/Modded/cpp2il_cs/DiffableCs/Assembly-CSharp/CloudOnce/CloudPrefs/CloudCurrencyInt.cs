namespace CloudOnce.CloudPrefs;

public sealed class CloudCurrencyInt : PersistentCurrency
{

	public int Additions
	{
		 get { } //Length: 44
	}

	public int DefaultValue
	{
		 get { } //Length: 32
	}

	public int Subtractions
	{
		 get { } //Length: 44
	}

	public int Value
	{
		 get { } //Length: 44
		 set { } //Length: 12
	}

	public CloudCurrencyInt(string key, int defaultValue = 0, bool allowNegative = false) { }

	public int get_Additions() { }

	public int get_DefaultValue() { }

	public int get_Subtractions() { }

	public int get_Value() { }

	public void set_Value(int value) { }

}


namespace CloudOnce.Internal;

public class PersistentCurrency : IPersistent
{
	private const string deviceIdKey = "CloudOnceDeviceID"; //Field offset: 0x0
	private static string s_deviceIdCache; //Field offset: 0x0
	private Dictionary<String, CurrencyValue> deviceCurrencyValues; //Field offset: 0x10
	private CurrencyValue thisDeviceCurrencyValue; //Field offset: 0x18
	private float otherDevicesValueCache; //Field offset: 0x20
	[CompilerGenerated]
	private string <Key>k__BackingField; //Field offset: 0x28
	[CompilerGenerated]
	private float <DefaultValue>k__BackingField; //Field offset: 0x30
	[CompilerGenerated]
	private bool <AllowNegative>k__BackingField; //Field offset: 0x34

	public float Additions
	{
		 get { } //Length: 392
	}

	public private bool AllowNegative
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private float DefaultValue
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	private static string DeviceID
	{
		private get { } //Length: 272
	}

	public private string Key
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public float Subtractions
	{
		 get { } //Length: 392
	}

	public float Value
	{
		 get { } //Length: 440
		 set { } //Length: 112
	}

	protected PersistentCurrency(string key, float defaultValue, bool allowNegative) { }

	private void CacheValueFromOtherDevices() { }

	public override void Flush() { }

	public float get_Additions() { }

	[CompilerGenerated]
	public bool get_AllowNegative() { }

	[CompilerGenerated]
	public float get_DefaultValue() { }

	private static string get_DeviceID() { }

	[CompilerGenerated]
	public string get_Key() { }

	public float get_Subtractions() { }

	public float get_Value() { }

	public override void Load(bool force = false) { }

	public override void Reset() { }

	[CompilerGenerated]
	private void set_AllowNegative(bool value) { }

	[CompilerGenerated]
	private void set_DefaultValue(float value) { }

	[CompilerGenerated]
	private void set_Key(string value) { }

	public void set_Value(float value) { }

}


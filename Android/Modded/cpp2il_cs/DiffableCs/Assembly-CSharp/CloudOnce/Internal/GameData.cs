namespace CloudOnce.Internal;

public class GameData
{
	private const string oldSyncableItemsKey = "SIs"; //Field offset: 0x0
	private const string oldSyncableCurrenciesKey = "SCs"; //Field offset: 0x0
	private const string syncableItemsKey = "i"; //Field offset: 0x0
	private const string syncableCurrenciesKey = "c"; //Field offset: 0x0
	[CompilerGenerated]
	private Dictionary<String, SyncableItem> <SyncableItems>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	private Dictionary<String, SyncableCurrency> <SyncableCurrencies>k__BackingField; //Field offset: 0x18
	[CompilerGenerated]
	private bool <IsDirty>k__BackingField; //Field offset: 0x20

	public bool IsDirty
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public Dictionary<String, SyncableCurrency> SyncableCurrencies
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public Dictionary<String, SyncableItem> SyncableItems
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public GameData() { }

	public GameData(string serializedData) { }

	[CompilerGenerated]
	public bool get_IsDirty() { }

	[CompilerGenerated]
	public Dictionary<String, SyncableCurrency> get_SyncableCurrencies() { }

	[CompilerGenerated]
	public Dictionary<String, SyncableItem> get_SyncableItems() { }

	public String[] GetAllKeys() { }

	public String[] MergeWith(GameData otherData) { }

	public string Serialize() { }

	[CompilerGenerated]
	public void set_IsDirty(bool value) { }

	[CompilerGenerated]
	public void set_SyncableCurrencies(Dictionary<String, SyncableCurrency> value) { }

	[CompilerGenerated]
	public void set_SyncableItems(Dictionary<String, SyncableItem> value) { }

}


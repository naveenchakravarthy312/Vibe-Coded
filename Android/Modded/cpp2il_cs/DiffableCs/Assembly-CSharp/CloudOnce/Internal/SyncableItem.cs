namespace CloudOnce.Internal;

public class SyncableItem : IEquatable<SyncableItem>, IJsonConvertible, IJsonSerializable, IJsonDeserializable
{
	private const string oldAliasValueString = "_vs"; //Field offset: 0x0
	private const string oldAliasMetadata = "_md"; //Field offset: 0x0
	private const string aliasValueString = "v"; //Field offset: 0x0
	private const string aliasMetadata = "m"; //Field offset: 0x0
	private string valueString; //Field offset: 0x10
	[CompilerGenerated]
	private SyncableItemMetaData <Metadata>k__BackingField; //Field offset: 0x18

	public private SyncableItemMetaData Metadata
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public string ValueString
	{
		 get { } //Length: 56
		 set { } //Length: 56
	}

	public SyncableItem(JSONObject itemData) { }

	public SyncableItem(string value, SyncableItemMetaData metadata) { }

	public override bool Equals(SyncableItem other) { }

	public override void FromJSONObject(JSONObject jsonObject) { }

	[CompilerGenerated]
	public SyncableItemMetaData get_Metadata() { }

	public string get_ValueString() { }

	[CompilerGenerated]
	private void set_Metadata(SyncableItemMetaData value) { }

	public void set_ValueString(string value) { }

	public override JSONObject ToJSONObject() { }

	public virtual string ToString() { }

}


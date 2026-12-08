namespace CloudOnce.Internal;

public class SyncableItemMetaData : IEquatable<SyncableItemMetaData>, IJsonConvertible, IJsonSerializable, IJsonDeserializable
{
	private const string oldAliasDataType = "dT"; //Field offset: 0x0
	private const string oldAliasPersistenceType = "pT"; //Field offset: 0x0
	private const string oldAliasTimestamp = "tS"; //Field offset: 0x0
	private const string aliasDataType = "d"; //Field offset: 0x0
	private const string aliasPersistenceType = "p"; //Field offset: 0x0
	private const string aliasTimestamp = "t"; //Field offset: 0x0
	[CompilerGenerated]
	private DataType <DataType>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	private PersistenceType <PersistenceType>k__BackingField; //Field offset: 0x12
	[CompilerGenerated]
	private DateTime <Timestamp>k__BackingField; //Field offset: 0x18

	public private DataType DataType
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private PersistenceType PersistenceType
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private DateTime Timestamp
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public SyncableItemMetaData(DataType dataType, PersistenceType persistenceType) { }

	public SyncableItemMetaData(JSONObject jsonObject) { }

	public override bool Equals(SyncableItemMetaData other) { }

	public override void FromJSONObject(JSONObject jsonObject) { }

	[CompilerGenerated]
	public DataType get_DataType() { }

	[CompilerGenerated]
	public PersistenceType get_PersistenceType() { }

	[CompilerGenerated]
	public DateTime get_Timestamp() { }

	[CompilerGenerated]
	private void set_DataType(DataType value) { }

	[CompilerGenerated]
	private void set_PersistenceType(PersistenceType value) { }

	[CompilerGenerated]
	private void set_Timestamp(DateTime value) { }

	public override JSONObject ToJSONObject() { }

	public virtual string ToString() { }

	public void UpdateDateTime() { }

}


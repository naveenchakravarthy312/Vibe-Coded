namespace CloudOnce.CloudPrefs;

public sealed class CloudUInt : PersistentValue<UInt32>
{

	public CloudUInt(string key, PersistenceType persistenceType, uint value = 0) { }

	public CloudUInt(string key, PersistenceType persistenceType, uint value, uint defaultValue) { }

}


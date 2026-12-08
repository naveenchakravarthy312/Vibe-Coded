namespace CloudOnce.CloudPrefs;

public sealed class CloudLong : PersistentValue<Int64>
{

	public CloudLong(string key, PersistenceType persistenceType, long value = 0) { }

	public CloudLong(string key, PersistenceType persistenceType, long value, long defaultValue) { }

}


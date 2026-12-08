namespace CloudOnce.CloudPrefs;

public sealed class CloudInt : PersistentValue<Int32>
{

	public CloudInt(string key, PersistenceType persistenceType, int value = 0) { }

	public CloudInt(string key, PersistenceType persistenceType, int value, int defaultValue) { }

}


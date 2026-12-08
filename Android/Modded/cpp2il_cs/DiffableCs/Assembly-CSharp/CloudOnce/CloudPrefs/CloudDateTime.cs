namespace CloudOnce.CloudPrefs;

public class CloudDateTime : PersistentValue<DateTime>
{

	public CloudDateTime(string key, PersistenceType persistenceType, DateTime value = null) { }

	public CloudDateTime(string key, PersistenceType persistenceType, DateTime value, DateTime defaultValue) { }

}


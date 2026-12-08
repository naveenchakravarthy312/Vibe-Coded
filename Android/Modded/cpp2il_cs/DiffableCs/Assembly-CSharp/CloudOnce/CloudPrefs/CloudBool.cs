namespace CloudOnce.CloudPrefs;

public sealed class CloudBool : PersistentValue<Boolean>
{

	public CloudBool(string key, PersistenceType persistenceType, bool value = false) { }

	public CloudBool(string key, PersistenceType persistenceType, bool value, bool defaultValue) { }

}


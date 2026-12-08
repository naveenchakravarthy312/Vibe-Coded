namespace CloudOnce.CloudPrefs;

public sealed class CloudString : PersistentValue<String>
{

	public CloudString(string key, PersistenceType persistenceType = 0, string value = "") { }

	public CloudString(string key, PersistenceType persistenceType, string value, string defaultValue) { }

}


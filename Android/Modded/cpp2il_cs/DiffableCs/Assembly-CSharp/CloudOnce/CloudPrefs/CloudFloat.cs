namespace CloudOnce.CloudPrefs;

public sealed class CloudFloat : PersistentValue<Single>
{

	public CloudFloat(string key, PersistenceType persistenceType, float value = 0) { }

	public CloudFloat(string key, PersistenceType persistenceType, float value, float defaultValue) { }

}


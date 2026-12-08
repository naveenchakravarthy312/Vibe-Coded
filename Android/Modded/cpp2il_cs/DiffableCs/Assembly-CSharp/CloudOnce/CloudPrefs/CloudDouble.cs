namespace CloudOnce.CloudPrefs;

public sealed class CloudDouble : PersistentValue<Double>
{

	public CloudDouble(string key, PersistenceType persistenceType, double value = 0) { }

	public CloudDouble(string key, PersistenceType persistenceType, double value, double defaultValue) { }

}


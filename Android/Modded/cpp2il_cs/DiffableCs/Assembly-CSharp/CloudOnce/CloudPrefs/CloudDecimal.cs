namespace CloudOnce.CloudPrefs;

public sealed class CloudDecimal : PersistentValue<Decimal>
{

	public CloudDecimal(string key, PersistenceType persistenceType, decimal value) { }

	public CloudDecimal(string key, PersistenceType persistenceType, decimal value, decimal defaultValue) { }

}


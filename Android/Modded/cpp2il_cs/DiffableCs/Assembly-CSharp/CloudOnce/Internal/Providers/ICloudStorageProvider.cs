namespace CloudOnce.Internal.Providers;

public interface ICloudStorageProvider
{

	public String[] ClearUnusedVariables() { }

	public void DeleteAll() { }

	public bool DeleteVariable(string key) { }

	public void Load() { }

	public bool ResetVariable(string key) { }

	public void Save() { }

	public void Synchronize() { }

}


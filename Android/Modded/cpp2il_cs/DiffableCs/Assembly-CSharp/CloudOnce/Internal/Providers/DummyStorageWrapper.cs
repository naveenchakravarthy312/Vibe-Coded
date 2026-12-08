namespace CloudOnce.Internal.Providers;

public class DummyStorageWrapper : ICloudStorageProvider
{
	private readonly CloudOnceEvents cloudOnceEvents; //Field offset: 0x10

	public DummyStorageWrapper(CloudOnceEvents events) { }

	public override String[] ClearUnusedVariables() { }

	public override void DeleteAll() { }

	public override bool DeleteVariable(string key) { }

	public override void Load() { }

	public override bool ResetVariable(string key) { }

	public override void Save() { }

	public override void Synchronize() { }

}


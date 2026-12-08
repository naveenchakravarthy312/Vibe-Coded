namespace Firebase.RemoteConfig;

internal class ConfigSettingsInternal : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public ulong fetch_timeout_in_milliseconds
	{
		 get { } //Length: 208
		 set { } //Length: 212
	}

	public ulong minimum_fetch_interval_in_milliseconds
	{
		 get { } //Length: 208
		 set { } //Length: 212
	}

	internal ConfigSettingsInternal(IntPtr cPtr, bool cMemoryOwn) { }

	internal ConfigSettingsInternal() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public ulong get_fetch_timeout_in_milliseconds() { }

	public ulong get_minimum_fetch_interval_in_milliseconds() { }

	internal static HandleRef getCPtr(ConfigSettingsInternal obj) { }

	public void set_fetch_timeout_in_milliseconds(ulong value) { }

	public void set_minimum_fetch_interval_in_milliseconds(ulong value) { }

	internal static HandleRef swigRelease(ConfigSettingsInternal obj) { }

}


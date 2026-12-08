namespace Firebase.RemoteConfig;

internal class ConfigUpdateInternal : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public StringList updated_keys
	{
		 get { } //Length: 264
		 set { } //Length: 236
	}

	internal ConfigUpdateInternal(IntPtr cPtr, bool cMemoryOwn) { }

	internal ConfigUpdateInternal() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public StringList get_updated_keys() { }

	internal static HandleRef getCPtr(ConfigUpdateInternal obj) { }

	public void set_updated_keys(StringList value) { }

	internal static HandleRef swigRelease(ConfigUpdateInternal obj) { }

}


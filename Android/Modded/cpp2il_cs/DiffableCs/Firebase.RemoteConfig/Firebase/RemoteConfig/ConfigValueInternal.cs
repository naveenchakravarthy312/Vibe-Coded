namespace Firebase.RemoteConfig;

internal class ConfigValueInternal : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public CharVector data
	{
		 get { } //Length: 264
		 set { } //Length: 236
	}

	public ValueSource source
	{
		 get { } //Length: 208
		 set { } //Length: 212
	}

	internal ConfigValueInternal(IntPtr cPtr, bool cMemoryOwn) { }

	internal ConfigValueInternal() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public CharVector get_data() { }

	public ValueSource get_source() { }

	internal static HandleRef getCPtr(ConfigValueInternal obj) { }

	public void set_data(CharVector value) { }

	public void set_source(ValueSource value) { }

	internal static HandleRef swigRelease(ConfigValueInternal obj) { }

}


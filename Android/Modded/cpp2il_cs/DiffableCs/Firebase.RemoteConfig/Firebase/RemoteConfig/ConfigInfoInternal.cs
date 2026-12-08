namespace Firebase.RemoteConfig;

internal class ConfigInfoInternal : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public ulong fetch_time
	{
		 get { } //Length: 208
		 set { } //Length: 212
	}

	public FetchFailureReason last_fetch_failure_reason
	{
		 get { } //Length: 208
		 set { } //Length: 212
	}

	public LastFetchStatus last_fetch_status
	{
		 get { } //Length: 208
		 set { } //Length: 212
	}

	public ulong throttled_end_time
	{
		 get { } //Length: 208
		 set { } //Length: 212
	}

	internal ConfigInfoInternal(IntPtr cPtr, bool cMemoryOwn) { }

	internal ConfigInfoInternal() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public ulong get_fetch_time() { }

	public FetchFailureReason get_last_fetch_failure_reason() { }

	public LastFetchStatus get_last_fetch_status() { }

	public ulong get_throttled_end_time() { }

	internal static HandleRef getCPtr(ConfigInfoInternal obj) { }

	public void set_fetch_time(ulong value) { }

	public void set_last_fetch_failure_reason(FetchFailureReason value) { }

	public void set_last_fetch_status(LastFetchStatus value) { }

	public void set_throttled_end_time(ulong value) { }

	internal static HandleRef swigRelease(ConfigInfoInternal obj) { }

}


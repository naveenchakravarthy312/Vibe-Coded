namespace Firebase.Firestore;

internal class SettingsProxy : IDisposable
{
	public static readonly long kCacheSizeUnlimited; //Field offset: 0x0
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	private static SettingsProxy() { }

	public SettingsProxy(SettingsProxy other) { }

	public SettingsProxy() { }

	internal SettingsProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public long cache_size_bytes() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(SettingsProxy obj) { }

	public string host() { }

	public bool is_persistence_enabled() { }

	public bool is_ssl_enabled() { }

	public void set_cache_size_bytes(long value) { }

	public void set_host(string host) { }

	public void set_persistence_enabled(bool enabled) { }

	public void set_ssl_enabled(bool enabled) { }

	internal static HandleRef swigRelease(SettingsProxy obj) { }

}


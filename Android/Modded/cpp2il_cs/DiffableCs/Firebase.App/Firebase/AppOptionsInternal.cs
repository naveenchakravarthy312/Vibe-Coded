namespace Firebase;

internal sealed class AppOptionsInternal : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	private bool swigCMemOwn; //Field offset: 0x20

	public string ApiKey
	{
		 get { } //Length: 200
		 set { } //Length: 204
	}

	public string AppId
	{
		 get { } //Length: 200
		 set { } //Length: 204
	}

	public Uri DatabaseUrl
	{
		 get { } //Length: 100
		 set { } //Length: 108
	}

	public string MessageSenderId
	{
		 get { } //Length: 200
		 set { } //Length: 204
	}

	public string PackageName
	{
		 get { } //Length: 200
		 set { } //Length: 204
	}

	public string ProjectId
	{
		 get { } //Length: 200
		 set { } //Length: 204
	}

	public string StorageBucket
	{
		 get { } //Length: 200
		 set { } //Length: 204
	}

	internal AppOptionsInternal(IntPtr cPtr, bool cMemoryOwn) { }

	internal AppOptionsInternal() { }

	public override void Dispose() { }

	public void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public string get_ApiKey() { }

	public string get_AppId() { }

	public Uri get_DatabaseUrl() { }

	public string get_MessageSenderId() { }

	public string get_PackageName() { }

	public string get_ProjectId() { }

	public string get_StorageBucket() { }

	internal static HandleRef getCPtr(AppOptionsInternal obj) { }

	internal string GetDatabaseUrlInternal() { }

	internal static AppOptionsInternal LoadFromJsonConfig(string config, AppOptionsInternal options) { }

	internal static AppOptionsInternal LoadFromJsonConfig(string config) { }

	public void set_ApiKey(string value) { }

	public void set_AppId(string value) { }

	public void set_DatabaseUrl(Uri value) { }

	public void set_MessageSenderId(string value) { }

	public void set_PackageName(string value) { }

	public void set_ProjectId(string value) { }

	public void set_StorageBucket(string value) { }

	internal void SetDatabaseUrlInternal(string url) { }

	internal static HandleRef swigRelease(AppOptionsInternal obj) { }

}


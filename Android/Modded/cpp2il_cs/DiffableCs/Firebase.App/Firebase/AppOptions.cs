namespace Firebase;

public sealed class AppOptions : IDisposable
{
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private Uri <DatabaseUrl>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private string <AppId>k__BackingField; //Field offset: 0x18
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private string <ApiKey>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private string <MessageSenderId>k__BackingField; //Field offset: 0x28
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private string <StorageBucket>k__BackingField; //Field offset: 0x30
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private string <ProjectId>k__BackingField; //Field offset: 0x38
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private string <PackageName>k__BackingField; //Field offset: 0x40

	public string ApiKey
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public string AppId
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public Uri DatabaseUrl
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public string MessageSenderId
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	internal string PackageName
	{
		[CompilerGenerated]
		internal get { } //Length: 8
		[CompilerGenerated]
		internal set { } //Length: 8
	}

	public string ProjectId
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public string StorageBucket
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public AppOptions() { }

	internal AppOptions(AppOptionsInternal other) { }

	internal AppOptionsInternal ConvertToInternal() { }

	public override void Dispose() { }

	[CompilerGenerated]
	public string get_ApiKey() { }

	[CompilerGenerated]
	public string get_AppId() { }

	[CompilerGenerated]
	public Uri get_DatabaseUrl() { }

	[CompilerGenerated]
	public string get_MessageSenderId() { }

	[CompilerGenerated]
	internal string get_PackageName() { }

	[CompilerGenerated]
	public string get_ProjectId() { }

	[CompilerGenerated]
	public string get_StorageBucket() { }

	public static AppOptions LoadFromJsonConfig(string json_config) { }

	[CompilerGenerated]
	public void set_ApiKey(string value) { }

	[CompilerGenerated]
	public void set_AppId(string value) { }

	[CompilerGenerated]
	public void set_DatabaseUrl(Uri value) { }

	[CompilerGenerated]
	public void set_MessageSenderId(string value) { }

	[CompilerGenerated]
	internal void set_PackageName(string value) { }

	[CompilerGenerated]
	public void set_ProjectId(string value) { }

	[CompilerGenerated]
	public void set_StorageBucket(string value) { }

}


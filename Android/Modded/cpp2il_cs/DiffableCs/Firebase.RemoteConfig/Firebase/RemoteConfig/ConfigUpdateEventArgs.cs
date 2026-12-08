namespace Firebase.RemoteConfig;

public sealed class ConfigUpdateEventArgs : EventArgs
{
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private IEnumerable<String> <UpdatedKeys>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private RemoteConfigError <Error>k__BackingField; //Field offset: 0x18

	public RemoteConfigError Error
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public IEnumerable<String> UpdatedKeys
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public ConfigUpdateEventArgs() { }

	[CompilerGenerated]
	public RemoteConfigError get_Error() { }

	[CompilerGenerated]
	public IEnumerable<String> get_UpdatedKeys() { }

	[CompilerGenerated]
	public void set_Error(RemoteConfigError value) { }

	[CompilerGenerated]
	public void set_UpdatedKeys(IEnumerable<String> value) { }

}


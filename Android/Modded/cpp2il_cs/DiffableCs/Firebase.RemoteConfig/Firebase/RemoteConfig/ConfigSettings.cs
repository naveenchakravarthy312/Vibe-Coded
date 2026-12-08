namespace Firebase.RemoteConfig;

public struct ConfigSettings
{
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private ulong <FetchTimeoutInMilliseconds>k__BackingField; //Field offset: 0x0
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private ulong <MinimumFetchIntervalInMilliseconds>k__BackingField; //Field offset: 0x8

	public ulong FetchTimeoutInMilliseconds
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public ulong MinimumFetchIntervalInMilliseconds
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	internal static ConfigSettings FromInternal(ConfigSettingsInternal csInternal) { }

	[CompilerGenerated]
	public ulong get_FetchTimeoutInMilliseconds() { }

	[CompilerGenerated]
	public ulong get_MinimumFetchIntervalInMilliseconds() { }

	[CompilerGenerated]
	public void set_FetchTimeoutInMilliseconds(ulong value) { }

	[CompilerGenerated]
	public void set_MinimumFetchIntervalInMilliseconds(ulong value) { }

	internal static ConfigSettingsInternal ToInternal(ConfigSettings cs) { }

}


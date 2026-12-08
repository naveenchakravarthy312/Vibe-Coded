namespace Firebase.RemoteConfig;

public sealed class ConfigInfo
{
	private DateTime UnixEpochUtc; //Field offset: 0x10
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private DateTime <FetchTime>k__BackingField; //Field offset: 0x18
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private DateTime <ThrottledEndTime>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private LastFetchStatus <LastFetchStatus>k__BackingField; //Field offset: 0x28
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private FetchFailureReason <LastFetchFailureReason>k__BackingField; //Field offset: 0x2C

	public internal DateTime FetchTime
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		internal set { } //Length: 8
	}

	public internal FetchFailureReason LastFetchFailureReason
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		internal set { } //Length: 8
	}

	public internal LastFetchStatus LastFetchStatus
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		internal set { } //Length: 8
	}

	public internal DateTime ThrottledEndTime
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		internal set { } //Length: 8
	}

	internal ConfigInfo(ConfigInfoInternal configInfoInternal) { }

	[CompilerGenerated]
	public DateTime get_FetchTime() { }

	[CompilerGenerated]
	public FetchFailureReason get_LastFetchFailureReason() { }

	[CompilerGenerated]
	public LastFetchStatus get_LastFetchStatus() { }

	[CompilerGenerated]
	public DateTime get_ThrottledEndTime() { }

	[CompilerGenerated]
	internal void set_FetchTime(DateTime value) { }

	[CompilerGenerated]
	internal void set_LastFetchFailureReason(FetchFailureReason value) { }

	[CompilerGenerated]
	internal void set_LastFetchStatus(LastFetchStatus value) { }

	[CompilerGenerated]
	internal void set_ThrottledEndTime(DateTime value) { }

}


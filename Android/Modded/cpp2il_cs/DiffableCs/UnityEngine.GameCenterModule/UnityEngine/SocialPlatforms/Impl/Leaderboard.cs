namespace UnityEngine.SocialPlatforms.Impl;

[Obsolete("Leaderboard is deprecated and will be removed in a future release.", False)]
public class Leaderboard : ILeaderboard
{
	private IScore[] m_Scores; //Field offset: 0x10
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private string <id>k__BackingField; //Field offset: 0x18
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private UserScope <userScope>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private Range <range>k__BackingField; //Field offset: 0x24
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private TimeScope <timeScope>k__BackingField; //Field offset: 0x2C

	public override string id
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override bool loading
	{
		 get { } //Length: 172
	}

	public override Range range
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override IScore[] scores
	{
		 get { } //Length: 8
	}

	public override TimeScope timeScope
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public override UserScope userScope
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	[CompilerGenerated]
	public override string get_id() { }

	public override bool get_loading() { }

	[CompilerGenerated]
	public override Range get_range() { }

	public override IScore[] get_scores() { }

	[CompilerGenerated]
	public override TimeScope get_timeScope() { }

	[CompilerGenerated]
	public override UserScope get_userScope() { }

	public void SetScores(IScore[] scores) { }

}


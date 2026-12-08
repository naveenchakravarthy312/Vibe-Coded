namespace UnityEngine.SocialPlatforms.Impl;

[Obsolete("Score is deprecated and will be removed in a future release.", False)]
public class Score : IScore
{
	private DateTime m_Date; //Field offset: 0x10
	private string m_FormattedValue; //Field offset: 0x18
	private string m_UserID; //Field offset: 0x20
	private int m_Rank; //Field offset: 0x28
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private string <leaderboardID>k__BackingField; //Field offset: 0x30
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private long <value>k__BackingField; //Field offset: 0x38

	public override string leaderboardID
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public override long value
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public Score(string leaderboardID, long value, string userID, DateTime date, string formattedValue, int rank) { }

	[CompilerGenerated]
	public override string get_leaderboardID() { }

	[CompilerGenerated]
	public override long get_value() { }

	[CompilerGenerated]
	public override void set_leaderboardID(string value) { }

	[CompilerGenerated]
	public override void set_value(long value) { }

	public virtual string ToString() { }

}


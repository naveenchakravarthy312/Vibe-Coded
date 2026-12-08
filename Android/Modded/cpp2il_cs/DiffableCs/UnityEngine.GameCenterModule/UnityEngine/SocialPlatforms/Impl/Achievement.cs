namespace UnityEngine.SocialPlatforms.Impl;

[Obsolete("Achievement is deprecated and will be removed in a future release.", False)]
public class Achievement : IAchievement
{
	private bool m_Completed; //Field offset: 0x10
	private bool m_Hidden; //Field offset: 0x11
	private DateTime m_LastReportedDate; //Field offset: 0x18
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private string <id>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private double <percentCompleted>k__BackingField; //Field offset: 0x28

	public override bool completed
	{
		 get { } //Length: 8
	}

	public override bool hidden
	{
		 get { } //Length: 8
	}

	public override string id
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public override DateTime lastReportedDate
	{
		 get { } //Length: 8
	}

	public override double percentCompleted
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public Achievement(string id, double percentCompleted, bool completed, bool hidden, DateTime lastReportedDate) { }

	public override bool get_completed() { }

	public override bool get_hidden() { }

	[CompilerGenerated]
	public override string get_id() { }

	public override DateTime get_lastReportedDate() { }

	[CompilerGenerated]
	public override double get_percentCompleted() { }

	[CompilerGenerated]
	public override void set_id(string value) { }

	[CompilerGenerated]
	public override void set_percentCompleted(double value) { }

	public void SetCompleted(bool value) { }

	public void SetHidden(bool value) { }

	public void SetLastReportedDate(DateTime date) { }

	public virtual string ToString() { }

}


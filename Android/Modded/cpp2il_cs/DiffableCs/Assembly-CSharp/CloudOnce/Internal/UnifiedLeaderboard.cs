namespace CloudOnce.Internal;

public class UnifiedLeaderboard
{
	private readonly string internalID; //Field offset: 0x10
	[CompilerGenerated]
	private string <ID>k__BackingField; //Field offset: 0x18

	public private string ID
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public UnifiedLeaderboard(string internalID, string platformID) { }

	[CompilerGenerated]
	public string get_ID() { }

	public void LoadScores(Action<IScore[]> callback) { }

	[CompilerGenerated]
	private void set_ID(string value) { }

	public void ShowOverlay() { }

	public void SubmitScore(long score, Action<CloudRequestResult`1<Boolean>> onComplete = null) { }

}


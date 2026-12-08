namespace GooglePlayGames.BasicApi;

public class ScorePageToken
{
	private string mId; //Field offset: 0x10
	private object mInternalObject; //Field offset: 0x18
	private LeaderboardCollection mCollection; //Field offset: 0x20
	private LeaderboardTimeSpan mTimespan; //Field offset: 0x24
	private ScorePageDirection mDirection; //Field offset: 0x28

	public LeaderboardCollection Collection
	{
		 get { } //Length: 8
	}

	public ScorePageDirection Direction
	{
		 get { } //Length: 8
	}

	internal object InternalObject
	{
		internal get { } //Length: 8
	}

	public string LeaderboardId
	{
		 get { } //Length: 8
	}

	public LeaderboardTimeSpan TimeSpan
	{
		 get { } //Length: 8
	}

	internal ScorePageToken(object internalObject, string id, LeaderboardCollection collection, LeaderboardTimeSpan timespan, ScorePageDirection direction) { }

	public LeaderboardCollection get_Collection() { }

	public ScorePageDirection get_Direction() { }

	internal object get_InternalObject() { }

	public string get_LeaderboardId() { }

	public LeaderboardTimeSpan get_TimeSpan() { }

}


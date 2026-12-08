namespace GooglePlayGames;

public class PlayGamesScore : IScore
{
	private string mLbId; //Field offset: 0x10
	private long mValue; //Field offset: 0x18
	private ulong mRank; //Field offset: 0x20
	private string mPlayerId; //Field offset: 0x28
	private string mMetadata; //Field offset: 0x30
	private DateTime mDate; //Field offset: 0x38

	public override DateTime date
	{
		 get { } //Length: 8
	}

	public override string formattedValue
	{
		 get { } //Length: 12
	}

	public override string leaderboardID
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public string metaData
	{
		 get { } //Length: 8
	}

	public override int rank
	{
		 get { } //Length: 8
	}

	public override string userID
	{
		 get { } //Length: 8
	}

	public override long value
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	internal PlayGamesScore(DateTime date, string leaderboardId, ulong rank, string playerId, ulong value, string metadata) { }

	public override DateTime get_date() { }

	public override string get_formattedValue() { }

	public override string get_leaderboardID() { }

	public string get_metaData() { }

	public override int get_rank() { }

	public override string get_userID() { }

	public override long get_value() { }

	public override void ReportScore(Action<Boolean> callback) { }

	public override void set_leaderboardID(string value) { }

	public override void set_value(long value) { }

}


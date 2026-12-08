namespace GooglePlayGames.BasicApi;

public class LeaderboardScoreData
{
	private string mId; //Field offset: 0x10
	private ResponseStatus mStatus; //Field offset: 0x18
	private ulong mApproxCount; //Field offset: 0x20
	private string mTitle; //Field offset: 0x28
	private IScore mPlayerScore; //Field offset: 0x30
	private ScorePageToken mPrevPage; //Field offset: 0x38
	private ScorePageToken mNextPage; //Field offset: 0x40
	private List<PlayGamesScore> mScores; //Field offset: 0x48

	public internal ulong ApproximateCount
	{
		 get { } //Length: 8
		internal set { } //Length: 8
	}

	public internal string Id
	{
		 get { } //Length: 8
		internal set { } //Length: 8
	}

	public internal ScorePageToken NextPageToken
	{
		 get { } //Length: 8
		internal set { } //Length: 8
	}

	public internal IScore PlayerScore
	{
		 get { } //Length: 8
		internal set { } //Length: 8
	}

	public internal ScorePageToken PrevPageToken
	{
		 get { } //Length: 8
		internal set { } //Length: 8
	}

	public IScore[] Scores
	{
		 get { } //Length: 80
	}

	public internal ResponseStatus Status
	{
		 get { } //Length: 8
		internal set { } //Length: 8
	}

	public internal string Title
	{
		 get { } //Length: 8
		internal set { } //Length: 8
	}

	public bool Valid
	{
		 get { } //Length: 20
	}

	internal LeaderboardScoreData(string leaderboardId) { }

	internal LeaderboardScoreData(string leaderboardId, ResponseStatus status) { }

	internal int AddScore(PlayGamesScore score) { }

	public ulong get_ApproximateCount() { }

	public string get_Id() { }

	public ScorePageToken get_NextPageToken() { }

	public IScore get_PlayerScore() { }

	public ScorePageToken get_PrevPageToken() { }

	public IScore[] get_Scores() { }

	public ResponseStatus get_Status() { }

	public string get_Title() { }

	public bool get_Valid() { }

	internal void set_ApproximateCount(ulong value) { }

	internal void set_Id(string value) { }

	internal void set_NextPageToken(ScorePageToken value) { }

	internal void set_PlayerScore(IScore value) { }

	internal void set_PrevPageToken(ScorePageToken value) { }

	internal void set_Status(ResponseStatus value) { }

	internal void set_Title(string value) { }

	public virtual string ToString() { }

}


namespace GooglePlayGames;

public class PlayGamesLeaderboard : ILeaderboard
{
	private string mId; //Field offset: 0x10
	private UserScope mUserScope; //Field offset: 0x18
	private Range mRange; //Field offset: 0x1C
	private TimeScope mTimeScope; //Field offset: 0x24
	private String[] mFilteredUserIds; //Field offset: 0x28
	private bool mLoading; //Field offset: 0x30
	private IScore mLocalUserScore; //Field offset: 0x38
	private uint mMaxRange; //Field offset: 0x40
	private List<PlayGamesScore> mScoreList; //Field offset: 0x48
	private string mTitle; //Field offset: 0x50

	public override string id
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public internal override bool loading
	{
		 get { } //Length: 8
		internal set { } //Length: 8
	}

	public override IScore localUserScore
	{
		 get { } //Length: 8
	}

	public override uint maxRange
	{
		 get { } //Length: 8
	}

	public override Range range
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public int ScoreCount
	{
		 get { } //Length: 72
	}

	public override IScore[] scores
	{
		 get { } //Length: 152
	}

	public override TimeScope timeScope
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public override string title
	{
		 get { } //Length: 8
	}

	public override UserScope userScope
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public PlayGamesLeaderboard(string id) { }

	internal int AddScore(PlayGamesScore score) { }

	public override string get_id() { }

	public override bool get_loading() { }

	public override IScore get_localUserScore() { }

	public override uint get_maxRange() { }

	public override Range get_range() { }

	public int get_ScoreCount() { }

	public override IScore[] get_scores() { }

	public override TimeScope get_timeScope() { }

	public override string get_title() { }

	public override UserScope get_userScope() { }

	internal bool HasAllScores() { }

	public override void LoadScores(Action<Boolean> callback) { }

	public override void set_id(string value) { }

	internal void set_loading(bool value) { }

	public override void set_range(Range value) { }

	public override void set_timeScope(TimeScope value) { }

	public override void set_userScope(UserScope value) { }

	internal bool SetFromData(LeaderboardScoreData data) { }

	internal void SetLocalUserScore(PlayGamesScore score) { }

	internal void SetMaxRange(ulong val) { }

	internal void SetTitle(string value) { }

	public override void SetUserFilter(String[] userIDs) { }

}


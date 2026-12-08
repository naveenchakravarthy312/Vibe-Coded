namespace GooglePlayGames;

internal class PlayGamesAchievement : IAchievement, IAchievementDescription
{
	private readonly ReportProgress mProgressCallback; //Field offset: 0x10
	private string mId; //Field offset: 0x18
	private bool mIsIncremental; //Field offset: 0x20
	private int mCurrentSteps; //Field offset: 0x24
	private int mTotalSteps; //Field offset: 0x28
	private double mPercentComplete; //Field offset: 0x30
	private bool mCompleted; //Field offset: 0x38
	private bool mHidden; //Field offset: 0x39
	private DateTime mLastModifiedTime; //Field offset: 0x40
	private string mTitle; //Field offset: 0x48
	private string mRevealedImageUrl; //Field offset: 0x50
	private string mUnlockedImageUrl; //Field offset: 0x58
	private UnityWebRequest mImageFetcher; //Field offset: 0x60
	private Texture2D mImage; //Field offset: 0x68
	private string mDescription; //Field offset: 0x70
	private ulong mPoints; //Field offset: 0x78

	public override string achievedDescription
	{
		 get { } //Length: 8
	}

	public override bool completed
	{
		 get { } //Length: 8
	}

	public int currentSteps
	{
		 get { } //Length: 8
	}

	public override bool hidden
	{
		 get { } //Length: 8
	}

	public override string id
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public override Texture2D image
	{
		 get { } //Length: 4
	}

	public bool isIncremental
	{
		 get { } //Length: 8
	}

	public override DateTime lastReportedDate
	{
		 get { } //Length: 8
	}

	public override double percentCompleted
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public override int points
	{
		 get { } //Length: 8
	}

	public override string title
	{
		 get { } //Length: 8
	}

	public int totalSteps
	{
		 get { } //Length: 8
	}

	public override string unachievedDescription
	{
		 get { } //Length: 8
	}

	internal PlayGamesAchievement() { }

	internal PlayGamesAchievement(ReportProgress progressCallback) { }

	internal PlayGamesAchievement(Achievement ach) { }

	public override string get_achievedDescription() { }

	public override bool get_completed() { }

	public int get_currentSteps() { }

	public override bool get_hidden() { }

	public override string get_id() { }

	public override Texture2D get_image() { }

	public bool get_isIncremental() { }

	public override DateTime get_lastReportedDate() { }

	public override double get_percentCompleted() { }

	public override int get_points() { }

	public override string get_title() { }

	public int get_totalSteps() { }

	public override string get_unachievedDescription() { }

	private Texture2D LoadImage() { }

	public override void ReportProgress(Action<Boolean> callback) { }

	public override void set_id(string value) { }

	public override void set_percentCompleted(double value) { }

}


namespace GooglePlayGames.BasicApi;

public class Achievement
{
	private static readonly DateTime UnixEpoch; //Field offset: 0x0
	private string mId; //Field offset: 0x10
	private bool mIsIncremental; //Field offset: 0x18
	private bool mIsRevealed; //Field offset: 0x19
	private bool mIsUnlocked; //Field offset: 0x1A
	private int mCurrentSteps; //Field offset: 0x1C
	private int mTotalSteps; //Field offset: 0x20
	private string mDescription; //Field offset: 0x28
	private string mName; //Field offset: 0x30
	private long mLastModifiedTime; //Field offset: 0x38
	private ulong mPoints; //Field offset: 0x40
	private string mRevealedImageUrl; //Field offset: 0x48
	private string mUnlockedImageUrl; //Field offset: 0x50

	public int CurrentSteps
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public string Description
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public string Id
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public bool IsIncremental
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public bool IsRevealed
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public bool IsUnlocked
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public DateTime LastModifiedTime
	{
		 get { } //Length: 164
		 set { } //Length: 248
	}

	public string Name
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public ulong Points
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public string RevealedImageUrl
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public int TotalSteps
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public string UnlockedImageUrl
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	private static Achievement() { }

	public Achievement() { }

	public int get_CurrentSteps() { }

	public string get_Description() { }

	public string get_Id() { }

	public bool get_IsIncremental() { }

	public bool get_IsRevealed() { }

	public bool get_IsUnlocked() { }

	public DateTime get_LastModifiedTime() { }

	public string get_Name() { }

	public ulong get_Points() { }

	public string get_RevealedImageUrl() { }

	public int get_TotalSteps() { }

	public string get_UnlockedImageUrl() { }

	public void set_CurrentSteps(int value) { }

	public void set_Description(string value) { }

	public void set_Id(string value) { }

	public void set_IsIncremental(bool value) { }

	public void set_IsRevealed(bool value) { }

	public void set_IsUnlocked(bool value) { }

	public void set_LastModifiedTime(DateTime value) { }

	public void set_Name(string value) { }

	public void set_Points(ulong value) { }

	public void set_RevealedImageUrl(string value) { }

	public void set_TotalSteps(int value) { }

	public void set_UnlockedImageUrl(string value) { }

	public virtual string ToString() { }

}


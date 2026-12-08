namespace GooglePlayGames.BasicApi;

public class PlayerStats
{
	private static float UNSET_VALUE; //Field offset: 0x0
	private bool mValid; //Field offset: 0x10
	private int mNumberOfPurchases; //Field offset: 0x14
	private float mAvgSessionLength; //Field offset: 0x18
	private int mDaysSinceLastPlayed; //Field offset: 0x1C
	private int mNumberOfSessions; //Field offset: 0x20
	private float mSessPercentile; //Field offset: 0x24
	private float mSpendPercentile; //Field offset: 0x28
	private float mSpendProbability; //Field offset: 0x2C
	private float mChurnProbability; //Field offset: 0x30
	private float mHighSpenderProbability; //Field offset: 0x34
	private float mTotalSpendNext28Days; //Field offset: 0x38

	public float AvgSessionLength
	{
		 get { } //Length: 8
	}

	public float ChurnProbability
	{
		 get { } //Length: 8
	}

	public int DaysSinceLastPlayed
	{
		 get { } //Length: 8
	}

	public float HighSpenderProbability
	{
		 get { } //Length: 8
	}

	public int NumberOfPurchases
	{
		 get { } //Length: 8
	}

	public int NumberOfSessions
	{
		 get { } //Length: 8
	}

	public float SessPercentile
	{
		 get { } //Length: 8
	}

	public float SpendPercentile
	{
		 get { } //Length: 8
	}

	public float SpendProbability
	{
		 get { } //Length: 8
	}

	public float TotalSpendNext28Days
	{
		 get { } //Length: 8
	}

	public bool Valid
	{
		 get { } //Length: 8
	}

	private static PlayerStats() { }

	public PlayerStats(int numberOfPurchases, float avgSessionLength, int daysSinceLastPlayed, int numberOfSessions, float sessPercentile, float spendPercentile, float spendProbability, float churnProbability, float highSpenderProbability, float totalSpendNext28Days) { }

	public PlayerStats() { }

	public float get_AvgSessionLength() { }

	public float get_ChurnProbability() { }

	public int get_DaysSinceLastPlayed() { }

	public float get_HighSpenderProbability() { }

	public int get_NumberOfPurchases() { }

	public int get_NumberOfSessions() { }

	public float get_SessPercentile() { }

	public float get_SpendPercentile() { }

	public float get_SpendProbability() { }

	public float get_TotalSpendNext28Days() { }

	public bool get_Valid() { }

	public bool HasAvgSessionLength() { }

	public bool HasChurnProbability() { }

	public bool HasDaysSinceLastPlayed() { }

	public bool HasHighSpenderProbability() { }

	public bool HasNumberOfPurchases() { }

	public bool HasNumberOfSessions() { }

	public bool HasSessPercentile() { }

	public bool HasSpendPercentile() { }

	public bool HasTotalSpendNext28Days() { }

}


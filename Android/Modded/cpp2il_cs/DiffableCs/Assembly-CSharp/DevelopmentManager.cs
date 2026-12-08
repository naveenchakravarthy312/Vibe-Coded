//Type is in global namespace

public class DevelopmentManager : MonoBehaviour
{
	public static DevelopmentManager ins; //Field offset: 0x0
	[Header("Reward Box")]
	public bool RewardBoxTest; //Field offset: 0x20
	public float RewardBoxRate; //Field offset: 0x24
	public float RewardBoxRateTest; //Field offset: 0x28
	[Header("Daily Reward")]
	public bool ActivateDailyReward; //Field offset: 0x2C
	public int DailyRewardClaimTime; //Field offset: 0x30
	public int DailyRewardStartLevel; //Field offset: 0x34
	[Header("Game Values")]
	public bool TimeIsCorrect; //Field offset: 0x38
	public int CarSaleShowTime; //Field offset: 0x3C
	[Header("Test Values")]
	public bool ServerApiTest; //Field offset: 0x40
	public bool AdCheckTest; //Field offset: 0x41
	public bool MediationTestSuite; //Field offset: 0x42
	public bool EventGameTest; //Field offset: 0x43
	public bool TutorialManagerTest; //Field offset: 0x44
	public int TestTutorialStartLevel; //Field offset: 0x48
	public bool UfoManagerTest; //Field offset: 0x4C
	public bool IAPIosTest; //Field offset: 0x4D

	public DevelopmentManager() { }

	private void Awake() { }

}


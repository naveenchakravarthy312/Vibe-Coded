//Type is in global namespace

public class SpeedRewardManager : MonoBehaviour
{
	public static SpeedRewardManager ins; //Field offset: 0x0
	private long speedRewardInterval; //Field offset: 0x20
	private Int64[] lastShowRewardTime; //Field offset: 0x28
	private ENUM_boosterRewardState[] itemState; //Field offset: 0x30
	private Single[] rewardMargin; //Field offset: 0x38

	public SpeedRewardManager() { }

	private void Awake() { }

	public void ChangeItemState(ENUM_boosterRewardState state, int index) { }

	public float GetRewardMargin(int index) { }

	public void LoadLastShowTime() { }

	public void RewardButton(int index) { }

	public void SaveLastShowTime() { }

	public ENUM_boosterRewardState ShouldShowItem(int index) { }

	public void UpdateLastShowTime(int index) { }

}


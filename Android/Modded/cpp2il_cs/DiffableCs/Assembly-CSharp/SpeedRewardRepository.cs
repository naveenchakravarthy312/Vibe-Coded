//Type is in global namespace

public class SpeedRewardRepository : MonoBehaviour
{
	public static SpeedRewardRepository ins; //Field offset: 0x0
	private STRUCT_speedReward[] gift; //Field offset: 0x20
	public string giftAssetsUrl; //Field offset: 0x28

	public SpeedRewardRepository() { }

	private void Awake() { }

	public STRUCT_speedReward GetGiftByCarIndex(int carIndex) { }

}


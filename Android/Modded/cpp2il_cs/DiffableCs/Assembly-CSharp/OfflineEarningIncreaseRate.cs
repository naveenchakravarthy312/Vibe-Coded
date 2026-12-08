//Type is in global namespace

public class OfflineEarningIncreaseRate : MonoBehaviour
{
	public static OfflineEarningIncreaseRate ins; //Field offset: 0x0
	private static byte _earningIncreasementPercentage; //Field offset: 0x8

	public OfflineEarningIncreaseRate() { }

	private void Awake() { }

	public static byte GetIncreasementPercentage() { }

	public void LoadDeclinePercentage() { }

	public void SaveDeclinePercentage() { }

	public void SetIncreasementPercentage(byte newPercentage) { }

}


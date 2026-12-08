//Type is in global namespace

public class SpeedRewardController : MonoBehaviour
{
	public Text coinReward; //Field offset: 0x20
	public Transform particleParent; //Field offset: 0x28
	[SerializeField]
	private int index; //Field offset: 0x30
	private ENUM_boosterRewardState state; //Field offset: 0x34

	public SpeedRewardController() { }

	public void AvailableItem() { }

	public void DeactiveItem() { }

	public void GetRewardButton() { }

	private void OnDisable() { }

	public void SetComplateItem() { }

	public void SetRewardText(double value) { }

}


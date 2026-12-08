//Type is in global namespace

public class DailyRewardSeventhDayItemModel : MonoBehaviour
{
	public Text daysText; //Field offset: 0x20
	public Text claimText; //Field offset: 0x28
	public List<Text> descriptionText; //Field offset: 0x30
	public List<Image> imagePrize; //Field offset: 0x38
	public Image status; //Field offset: 0x40
	public Image dailyClaimedDarkImage; //Field offset: 0x48
	public GameObject boarder; //Field offset: 0x50
	public GameObject backLight; //Field offset: 0x58
	public Button claimButton; //Field offset: 0x60

	public DailyRewardSeventhDayItemModel() { }

}


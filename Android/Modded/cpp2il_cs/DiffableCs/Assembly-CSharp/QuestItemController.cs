//Type is in global namespace

public class QuestItemController : MonoBehaviour
{
	public Text questTitle; //Field offset: 0x20
	public Text progressBarText; //Field offset: 0x28
	public Text prizeText; //Field offset: 0x30
	public Image prizeImage; //Field offset: 0x38
	public Slider progressBarSlider; //Field offset: 0x40
	public GameObject claimButton; //Field offset: 0x48
	public ENUM_questStatus _Status; //Field offset: 0x50
	public ENUM_questPrizeType _prizeType; //Field offset: 0x54
	public int _prizeValue; //Field offset: 0x58
	public ENUM_questMode questMode; //Field offset: 0x5C
	public ENUM_dailyMode _dailyMode; //Field offset: 0x60
	private int _carRequireIndex; //Field offset: 0x64
	private int _requireQuantity; //Field offset: 0x68
	private int _progress; //Field offset: 0x6C
	private int _id; //Field offset: 0x70
	private int _nextQuest; //Field offset: 0x74
	public Transform particlePos; //Field offset: 0x78

	public QuestItemController() { }

	public void ClaimQuest() { }

	public int GetCarRequireIndex() { }

	public int GetID() { }

	public int GetProgress() { }

	public int GetRequireQuantity() { }

	public void SetCarRequireIndex(int carIndex) { }

	public void SetDailyQuestItem(int id, string title, int prizeValue, int requireQuantity, ENUM_questStatus status, ENUM_dailyMode dailyMode) { }

	public void SetGloryQuestItem(ENUM_gloryRanking quest, ENUM_questStatus status) { }

	public void SetProgress(int progress) { }

	public void SetQuestItem(int id, int prizeValue, int requireQuantity, int carIndex, ENUM_questStatus status, int nextQuest, ENUM_raceType raceType) { }

	public void SetRequireQuantity(int requireQuantity) { }

	public void UpdateQuestItemUI() { }

}


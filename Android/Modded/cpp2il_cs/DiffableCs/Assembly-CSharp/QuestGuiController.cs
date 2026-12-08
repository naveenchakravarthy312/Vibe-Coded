//Type is in global namespace

public class QuestGuiController : MonoBehaviour
{
	public static QuestGuiController ins; //Field offset: 0x0
	private int lvl_Central; //Field offset: 0x20
	private int lvl_Space; //Field offset: 0x24
	private int lvl_Thunder; //Field offset: 0x28
	public Transform dailyQuestContent; //Field offset: 0x30
	public Transform achievementsQuestContent; //Field offset: 0x38
	public GameObject questItemPrefab; //Field offset: 0x40
	public Sprite[] prizesSprite; //Field offset: 0x48
	public GameObject dailyTitle; //Field offset: 0x50

	public QuestGuiController() { }

	public void AddItemToQuest(int id) { }

	private void Awake() { }

	public void FillDailyQuestItems(STRUCT_quest[] dailyQuest) { }

	public void FillGloryQuestItems(ENUM_gloryRanking gloryQuest) { }

	public void FillQuestItems(STRUCT_quest[] quests) { }

	private void OnEnable() { }

}


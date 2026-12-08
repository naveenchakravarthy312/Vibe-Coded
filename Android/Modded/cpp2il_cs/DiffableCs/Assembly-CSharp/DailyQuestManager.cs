//Type is in global namespace

public class DailyQuestManager : MonoBehaviour
{
	public static DailyQuestManager ins; //Field offset: 0x0
	private List<QuestItemController> dailyQuestItemController; //Field offset: 0x20

	public DailyQuestManager() { }

	public void AddToQuestList(QuestItemController questItem) { }

	private void Awake() { }

	public void ClaimDailyItem(QuestItemController questItem) { }

	public void IsReloadDailyQuest() { }

	public void UpdateDailyQuestItem(int id) { }

}


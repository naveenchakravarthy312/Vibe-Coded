//Type is in global namespace

public class QuestRepository : MonoBehaviour
{
	public static QuestRepository ins; //Field offset: 0x0
	public STRUCT_quest[] Quests; //Field offset: 0x20
	public STRUCT_quest[] DailyQuest; //Field offset: 0x28
	public string questAssetsUrl; //Field offset: 0x30
	public string dailyQuestAssetsUrl; //Field offset: 0x38
	private int lastDailyTime; //Field offset: 0x40
	private ENUM_gloryRanking CurrentGloryQuest; //Field offset: 0x44

	public QuestRepository() { }

	private void Awake() { }

	public void ChangeDailyQuestStatusToAvailable() { }

	public void ChangeDailyQuestStatusToComplateById(int id) { }

	public void ChangeDailyQuestStatusToDoneById(int id) { }

	public void ChangeQuestStatusToAvailable(int id) { }

	public void ChangeQuestStatusToComplateById(int id) { }

	public void ChangeQuestStatusToDoneById(int id) { }

	public void CheckUnlockedItem() { }

	public STRUCT_quest[] GetAllDailyQuest() { }

	public STRUCT_quest[] GetAllQuest() { }

	public ENUM_gloryRanking GetGloryQuest() { }

	public int GetLastDailyTime() { }

	public STRUCT_quest GetQuestById(int id) { }

	public void LoadProgressAndStatus() { }

	public void SaveProgressAndStatus() { }

	public void SetCurrentGloryQuest(ENUM_gloryRanking gloryQuest) { }

	public void SetLastDailyTime() { }

}


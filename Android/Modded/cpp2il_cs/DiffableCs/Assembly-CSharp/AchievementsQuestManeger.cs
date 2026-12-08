//Type is in global namespace

public class AchievementsQuestManeger : MonoBehaviour
{
	public static AchievementsQuestManeger ins; //Field offset: 0x0
	private List<QuestItemController> questItemController; //Field offset: 0x20

	public AchievementsQuestManeger() { }

	public void AddToQuestList(QuestItemController questItem) { }

	private void Awake() { }

	public void ClaimQuestItem(QuestItemController questItem) { }

	public void UpdateQuestItem(int id) { }

}


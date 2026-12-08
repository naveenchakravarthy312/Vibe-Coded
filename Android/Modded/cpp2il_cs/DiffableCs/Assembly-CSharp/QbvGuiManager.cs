//Type is in global namespace

public class QbvGuiManager : MonoBehaviour
{
	[Header("Windows Gameobjects")]
	public GameObject QuestWindow; //Field offset: 0x20
	public GameObject BoostsWindow; //Field offset: 0x28
	public GameObject VipWindow; //Field offset: 0x30
	[Header("footer nav items background GameObjects")]
	public GameObject QuestNavBackground; //Field offset: 0x38
	public GameObject BoostsNavBackground; //Field offset: 0x40
	public GameObject VipNavBackground; //Field offset: 0x48

	public QbvGuiManager() { }

	private void CloseAllWindows() { }

	public void HideAllBackgrounds() { }

	private void OnEnable() { }

	public void OpenBoosts() { }

	public void OpenQuest() { }

	public void OpenVip() { }

	public void ShowBackground(ENUM_footerNavMenuItems menu) { }

}


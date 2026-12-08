//Type is in global namespace

public class UnlockedIemGuiController : MonoBehaviour
{
	public static UnlockedIemGuiController ins; //Field offset: 0x0
	public Image icon; //Field offset: 0x20
	public Text title; //Field offset: 0x28
	public Button eventButton; //Field offset: 0x30
	public Sprite luckySpine; //Field offset: 0x38
	public Sprite boosterSpr; //Field offset: 0x40
	public Sprite eventIcon; //Field offset: 0x48
	public Sprite tournament; //Field offset: 0x50
	private bool isEvent; //Field offset: 0x58

	public UnlockedIemGuiController() { }

	private void Awake() { }

	public void CloseWindow(bool flag = false) { }

	public void SetEventGui() { }

	public void SetGuiItem(int id) { }

}


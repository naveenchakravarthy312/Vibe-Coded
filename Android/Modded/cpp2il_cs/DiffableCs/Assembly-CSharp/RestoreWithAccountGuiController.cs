//Type is in global namespace

public class RestoreWithAccountGuiController : MonoBehaviour
{
	public static RestoreWithAccountGuiController ins; //Field offset: 0x0
	[Header("Device Item")]
	public Text totalCoinDevice; //Field offset: 0x20
	public Text quantityCoinDevice; //Field offset: 0x28
	public Text diamondDevice; //Field offset: 0x30
	public Text levelDevice; //Field offset: 0x38
	[Header("Account Item")]
	public Text totalCoinAccount; //Field offset: 0x40
	public Text quantityCoinAccount; //Field offset: 0x48
	public Text diamondAccount; //Field offset: 0x50
	public Text levelAccount; //Field offset: 0x58

	public RestoreWithAccountGuiController() { }

	private void Awake() { }

	public void RestoreAccountButton() { }

	public void RestoreDeviceButton() { }

	public void SetAccountUiItem(string lvl, string diamond, string totalCoin, string coin) { }

	public void SetDeviceUiItem() { }

}


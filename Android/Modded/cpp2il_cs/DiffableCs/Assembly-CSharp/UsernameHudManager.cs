//Type is in global namespace

public class UsernameHudManager : MonoBehaviour
{
	public static UsernameHudManager ins; //Field offset: 0x0
	public InputField username; //Field offset: 0x20
	public Button continueBtn; //Field offset: 0x28
	public GameObject loading; //Field offset: 0x30
	public int characterLimit; //Field offset: 0x38

	public UsernameHudManager() { }

	private void Awake() { }

	public void ChangeUsernameButton() { }

	public void CheckedInputText() { }

	public void Closeloading() { }

	public void InteractableButton() { }

	public void NotInteractableButton() { }

	private void OnEnable() { }

}


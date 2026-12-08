namespace CloudOnce.QuickStart;

[AddComponentMenu("CloudOnce/Google Sign In-Out Button", 5)]
public class GoogleSignOutButton : MonoBehaviour
{
	private Button cachedButton; //Field offset: 0x20
	private Text textComponent; //Field offset: 0x28

	private Button CachedButton
	{
		private get { } //Length: 112
	}

	private Text TextComponent
	{
		private get { } //Length: 112
	}

	public GoogleSignOutButton() { }

	private void Awake() { }

	private Button get_CachedButton() { }

	private Text get_TextComponent() { }

	private void OnButtonClicked() { }

	private void OnDestroy() { }

	private void OnEnable() { }

	private void UpdateButtonText(bool isSignedIn) { }

}


//Type is in global namespace

public class GooglePlayGuiController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action<Boolean> <>9__7_0; //Field offset: 0x8

		private static <>c() { }

		public <>c() { }

		internal void <SignButton>b__7_0(bool _callback) { }

	}

	private const string logoutNote = "You are logged in with Google Play. To log out, please use the Google Play Games app settings."; //Field offset: 0x0
	private const string loginNote = "If you log in, all information, including your level, Cars you have received, purchases, etc., will be held liable."; //Field offset: 0x0
	public Text titleText; //Field offset: 0x20
	public Text noteText; //Field offset: 0x28
	public Text buttontext; //Field offset: 0x30
	public Button signButton; //Field offset: 0x38

	public GooglePlayGuiController() { }

	private void OnEnable() { }

	public void SignButton() { }

}


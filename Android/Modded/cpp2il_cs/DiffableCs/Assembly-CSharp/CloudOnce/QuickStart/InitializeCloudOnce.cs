namespace CloudOnce.QuickStart;

[AddComponentMenu("CloudOnce/Initialize CloudOnce", 0)]
public class InitializeCloudOnce : MonoBehaviour
{
	[SerializeField]
	private bool cloudSaveEnabled; //Field offset: 0x20
	[SerializeField]
	private bool autoSignIn; //Field offset: 0x21
	[SerializeField]
	private bool autoCloudLoad; //Field offset: 0x22

	public InitializeCloudOnce() { }

	private void Awake() { }

	private void OnCloudLoadCompleted(bool state) { }

	private void OnEventInitComp() { }

	private void OnEventSignFail() { }

	private void OnEventSignIn(bool isSignIn) { }

	private void PrintOnText(string msg) { }

}


namespace CloudOnce.QuickStart;

[AddComponentMenu("CloudOnce/Load Scene On Event", 1)]
public class LoadSceneOnCloudOnceEvent : MonoBehaviour
{
	private enum CloudOnceEvent
	{
		OnInitializeComplete = 0,
		OnCloudLoadComplete = 1,
		OnSignedInChanged = 2,
	}

	[SerializeField]
	private CloudOnceEvent cloudOnceEvent; //Field offset: 0x20
	[SerializeField]
	private string sceneName; //Field offset: 0x28
	[SerializeField]
	private bool loadAdditive; //Field offset: 0x30
	[SerializeField]
	private bool loadAsync; //Field offset: 0x31

	public LoadSceneOnCloudOnceEvent() { }

	private void Awake() { }

	private void LoadScene() { }

	private void OnCloudLoadComplete(bool result) { }

	private void OnInitializeComplete() { }

	private void OnSignedInChanged(bool isSignedIn) { }

	private void UnsubscribeEvents() { }

}


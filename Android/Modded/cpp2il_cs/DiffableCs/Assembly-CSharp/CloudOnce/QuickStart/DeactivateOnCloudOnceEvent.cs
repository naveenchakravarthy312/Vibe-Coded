namespace CloudOnce.QuickStart;

[AddComponentMenu("CloudOnce/Deactivate On Event", 2)]
public class DeactivateOnCloudOnceEvent : MonoBehaviour
{
	private enum CloudOnceEvent
	{
		OnInitializeComplete = 0,
		OnCloudLoadComplete = 1,
		OnSignedInChanged = 2,
	}

	[SerializeField]
	private CloudOnceEvent cloudOnceEvent; //Field offset: 0x20

	public DeactivateOnCloudOnceEvent() { }

	private void Awake() { }

	private void OnCloudLoadComplete(bool result) { }

	private void OnInitializeComplete() { }

	private void OnSignedInChanged(bool isSignedIn) { }

	private void UnsubscribeEvents() { }

}


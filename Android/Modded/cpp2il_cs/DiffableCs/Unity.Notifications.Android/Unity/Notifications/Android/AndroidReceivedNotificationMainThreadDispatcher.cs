namespace Unity.Notifications.Android;

public class AndroidReceivedNotificationMainThreadDispatcher : MonoBehaviour
{
	private static AndroidReceivedNotificationMainThreadDispatcher instance; //Field offset: 0x0
	private List<AndroidJavaObject> m_ReceivedNotificationQueue; //Field offset: 0x20
	private List<AndroidJavaObject> m_ReceivedNotificationList; //Field offset: 0x28

	public AndroidReceivedNotificationMainThreadDispatcher() { }

	private void Awake() { }

	internal void EnqueueReceivedNotification(AndroidJavaObject notification) { }

	internal static AndroidReceivedNotificationMainThreadDispatcher GetInstance() { }

	private void OnDestroy() { }

	public void Update() { }

}


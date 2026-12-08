//Type is in global namespace

public class LocalNotificationManager : MonoBehaviour
{
	internal struct notificationTitle
	{
		public string subject; //Field offset: 0x0
		public string message; //Field offset: 0x8

	}

	public static LocalNotificationManager ins; //Field offset: 0x0
	public const string ChannelId = "dailyReward"; //Field offset: 0x0
	private GameNotificationsManager manager; //Field offset: 0x20
	public notificationTitle[] notifMessage; //Field offset: 0x28
	public notificationTitle _notification; //Field offset: 0x30
	public string SmallIconId; //Field offset: 0x40
	public string LargeIconId; //Field offset: 0x48
	public bool IsTest; //Field offset: 0x50

	public LocalNotificationManager() { }

	private void Awake() { }

	public void SetDaillyRewardNotification() { }

}


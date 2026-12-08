//Type is in global namespace

public class GameNotificationsManager : MonoBehaviour
{
	public const string notifID = "_notification_offlineEarning"; //Field offset: 0x0
	public static GameNotificationsManager ins; //Field offset: 0x0
	private AndroidNotificationChannel DailyChanel; //Field offset: 0x20
	private AndroidNotificationChannel offlineChannel; //Field offset: 0x58

	public GameNotificationsManager() { }

	private void Awake() { }

	private void RegisterDailyRewardChanel() { }

	private void RegisterOfflineChannel() { }

	public void SendOfflineNotifAndroid(string Title, string Text, string SmallIcon, string LargeIcon, int minuteToFire, string categoryID) { }

}


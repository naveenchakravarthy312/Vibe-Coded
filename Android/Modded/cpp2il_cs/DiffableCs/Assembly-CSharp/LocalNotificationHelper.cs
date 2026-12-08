//Type is in global namespace

public class LocalNotificationHelper : MonoBehaviour
{
	public static LocalNotificationHelper ins; //Field offset: 0x0
	public notificationTitle[] notifMessage; //Field offset: 0x20
	public notificationTitle _notification; //Field offset: 0x28
	public String[] color; //Field offset: 0x38
	public String[] text; //Field offset: 0x40
	public string imageUrl; //Field offset: 0x48
	public int delay_min; //Field offset: 0x50
	public bool applicationJustPaused; //Field offset: 0x54

	public LocalNotificationHelper() { }

	private void Awake() { }

	public void CancelAllLoaclNotifications() { }

	public void DailyRewardLocalNotification(int _delay_Seconds) { }

	public void SendNotification(string title, string message, int fireTime, string channel_id) { }

	private void Start() { }

}


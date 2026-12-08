//Type is in global namespace

public class MobileNotificationManager : MonoBehaviour
{
	private static int identifier; //Field offset: 0x0
	public static notificationTitle _notification; //Field offset: 0x8
	public static int upperLimit; //Field offset: 0x18
	public static int lowerLimit; //Field offset: 0x1C
	public static int fireTime; //Field offset: 0x20
	public static int repeatInterval; //Field offset: 0x24
	public notificationTitle[] notifMessage; //Field offset: 0x20

	private static MobileNotificationManager() { }

	public MobileNotificationManager() { }

	private void OnApplicationPause(bool pause) { }

	public static void SetNotification() { }

	private void Start() { }

}


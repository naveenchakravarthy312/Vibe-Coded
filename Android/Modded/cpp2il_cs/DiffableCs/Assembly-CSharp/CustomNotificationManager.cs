//Type is in global namespace

public class CustomNotificationManager : MonoBehaviour
{
	private static string type; //Field offset: 0x0
	private static string rewardId; //Field offset: 0x8
	private static string giftType; //Field offset: 0x10
	private static int giftCount; //Field offset: 0x18
	private static int giftIndex; //Field offset: 0x1C

	private static CustomNotificationManager() { }

	public CustomNotificationManager() { }

	public void GetIntentGiftCount(string count) { }

	public void GetIntentGiftIndex(string index) { }

	public void GetIntentGiftType(string giftType) { }

	public void GetIntentRewardId(string id) { }

	public void GetIntetType(string type) { }

	public static int GetNotificationGiftCount() { }

	public static int GetNotificationGiftIndex() { }

	public static string GetNotificationGiftType() { }

	public static string GetNotificationRewardId() { }

	public static string GetNotificationType() { }

	public static void ResetRewardId() { }

}


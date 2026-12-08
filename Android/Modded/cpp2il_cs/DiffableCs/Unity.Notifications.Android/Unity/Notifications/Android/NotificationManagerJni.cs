namespace Unity.Notifications.Android;

internal struct NotificationManagerJni
{
	private AndroidJavaClass klass; //Field offset: 0x0
	private AndroidJavaObject self; //Field offset: 0x8
	public AndroidJavaObject KEY_FIRE_TIME; //Field offset: 0x10
	public AndroidJavaObject KEY_ID; //Field offset: 0x18
	public AndroidJavaObject KEY_INTENT_DATA; //Field offset: 0x20
	public AndroidJavaObject KEY_LARGE_ICON; //Field offset: 0x28
	public AndroidJavaObject KEY_REPEAT_INTERVAL; //Field offset: 0x30
	public AndroidJavaObject KEY_NOTIFICATION; //Field offset: 0x38
	public AndroidJavaObject KEY_SMALL_ICON; //Field offset: 0x40
	public AndroidJavaObject KEY_SHOW_IN_FOREGROUND; //Field offset: 0x48
	public AndroidJavaObject KEY_BIG_PICTURE; //Field offset: 0x50
	public string KEY_BIG_LARGE_ICON; //Field offset: 0x58
	public string KEY_BIG_CONTENT_TITLE; //Field offset: 0x60
	public string KEY_BIG_SUMMARY_TEXT; //Field offset: 0x68
	public string KEY_BIG_CONTENT_DESCRIPTION; //Field offset: 0x70
	public string KEY_BIG_SHOW_WHEN_COLLAPSED; //Field offset: 0x78
	private IntPtr getNotificationFromIntent; //Field offset: 0x80
	private IntPtr setNotificationIcon; //Field offset: 0x88
	private IntPtr setNotificationColor; //Field offset: 0x90
	private IntPtr getNotificationColor; //Field offset: 0x98
	private IntPtr setNotificationUsesChronometer; //Field offset: 0xA0
	private IntPtr setNotificationGroupAlertBehavior; //Field offset: 0xA8
	private IntPtr getNotificationGroupAlertBehavior; //Field offset: 0xB0
	private IntPtr getNotificationChannelId; //Field offset: 0xB8
	private IntPtr scheduleNotification; //Field offset: 0xC0
	private IntPtr createNotificationBuilder; //Field offset: 0xC8

	public NotificationManagerJni(AndroidJavaClass clazz, AndroidJavaObject obj) { }

	public PermissionStatus AreNotificationsEnabled() { }

	public void CancelAllNotifications() { }

	public void CancelAllPendingNotificationIntents() { }

	public void CancelDisplayedNotification(int id) { }

	public void CancelPendingNotification(int id) { }

	public bool CanScheduleExactAlarms() { }

	public bool CheckIfPendingNotificationIsRegistered(int id) { }

	public int CheckNotificationStatus(int id) { }

	private void CollectMethods(AndroidJavaClass clazz) { }

	public AndroidJavaObject CreateNotificationBuilder(string channelId) { }

	public void DeleteNotificationChannel(string channelId) { }

	public void DeleteNotificationChannelGroup(string id) { }

	public string GetNotificationChannelId(AndroidJavaObject notification) { }

	public AndroidJavaObject[] GetNotificationChannels() { }

	public Nullable<Color> GetNotificationColor(AndroidJavaObject notification) { }

	public AndroidJavaObject GetNotificationFromIntent(AndroidJavaObject intent) { }

	public int GetNotificationGroupAlertBehavior(AndroidJavaObject notification) { }

	public void RegisterNotificationChannel(AndroidNotificationChannel channel) { }

	public void RegisterNotificationChannelGroup(AndroidNotificationChannelGroup group) { }

	public int ScheduleNotification(AndroidJavaObject notificationBuilder, bool customized) { }

	public void SetNotificationColor(AndroidJavaObject builder, int color) { }

	public void SetNotificationGroupAlertBehavior(AndroidJavaObject builder, int groupAlertBehaviour) { }

	public void SetNotificationIcon(AndroidJavaObject builder, AndroidJavaObject keyName, string icon) { }

	public void SetNotificationUsesChronometer(AndroidJavaObject builder, bool usesStopwatch) { }

	public void SetupBigPictureStyle(AndroidJavaObject builder, BigPictureStyle bigPicture) { }

	public void ShowNotificationSettings(string channelId) { }

}


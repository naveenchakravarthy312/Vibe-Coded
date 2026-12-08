namespace Unity.Notifications.Android;

internal struct JniApi
{
	public NotificationManagerJni NotificationManager; //Field offset: 0x0
	public NotificationJni Notification; //Field offset: 0xD0
	public NotificationBuilderJni NotificationBuilder; //Field offset: 0x130
	public BundleJni Bundle; //Field offset: 0x188

	public JniApi(AndroidJavaClass notificationManagerClass, AndroidJavaObject notificationManager) { }

	public static IntPtr FindField(AndroidJavaClass clazz, string name, string signature, bool isStatic) { }

	public static IntPtr FindMethod(AndroidJavaClass clazz, string name, string signature, bool isStatic) { }

}


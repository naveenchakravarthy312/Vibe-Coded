namespace Unity.Notifications.Android;

public class AndroidNotificationCenter
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0

		private static <>c() { }

		public <>c() { }

		internal void <.cctor>b__55_0(AndroidNotificationIntentData <p0>) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass31_0
	{
		public string channelId; //Field offset: 0x10

		public <>c__DisplayClass31_0() { }

		internal bool <GetNotificationChannel>b__0(AndroidNotificationChannel channel) { }

	}

	internal sealed class NotificationReceivedCallback : MulticastDelegate
	{

		public NotificationReceivedCallback(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(AndroidNotificationIntentData data, AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke(AndroidNotificationIntentData data) { }

	}

	private static int API_NOTIFICATIONS_CAN_BE_BLOCKED; //Field offset: 0x0
	private static int API_POST_NOTIFICATIONS_PERMISSION_REQUIRED; //Field offset: 0x4
	internal static string PERMISSION_POST_NOTIFICATIONS; //Field offset: 0x8
	public static string SETTING_POST_NOTIFICATIONS_PERMISSION; //Field offset: 0x10
	[CompilerGenerated]
	private static NotificationReceivedCallback OnNotificationReceived; //Field offset: 0x18
	private static AndroidJavaObject s_CurrentActivity; //Field offset: 0x20
	private static JniApi s_Jni; //Field offset: 0x28
	private static int s_DeviceApiLevel; //Field offset: 0x1F8
	private static int s_TargetApiLevel; //Field offset: 0x1FC
	private static bool s_Initialized; //Field offset: 0x200

	public static event NotificationReceivedCallback OnNotificationReceived
	{
		[CompilerGenerated]
		 add { } //Length: 220
		[CompilerGenerated]
		 remove { } //Length: 220
	}

	internal static bool CanRequestPermissionToPost
	{
		internal get { } //Length: 132
	}

	public static bool IgnoringBatteryOptimizations
	{
		 get { } //Length: 964
	}

	public static bool ShouldShowPermissionToPostRationale
	{
		 get { } //Length: 156
	}

	public static PermissionStatus UserPermissionToPost
	{
		 get { } //Length: 348
	}

	public static bool UsingExactScheduling
	{
		 get { } //Length: 128
	}

	private static AndroidNotificationCenter() { }

	public AndroidNotificationCenter() { }

	[CompilerGenerated]
	public static void add_OnNotificationReceived(NotificationReceivedCallback value) { }

	public static void CancelAllDisplayedNotifications() { }

	public static void CancelAllNotifications() { }

	public static void CancelAllScheduledNotifications() { }

	public static void CancelDisplayedNotification(int id) { }

	public static void CancelNotification(int id) { }

	public static void CancelScheduledNotification(int id) { }

	public static NotificationStatus CheckScheduledNotificationStatus(int id) { }

	public static AndroidJavaObject CreateNotificationBuilder(int id, AndroidNotification notification, string channelId) { }

	private static void CreateNotificationBuilder(AndroidNotification notification, string channelId, out AndroidJavaObject notificationBuilder, out AndroidJavaObject extras) { }

	public static AndroidJavaObject CreateNotificationBuilder(AndroidNotification notification, string channelId) { }

	public static void DeleteNotificationChannel(string channelId) { }

	public static void DeleteNotificationChannelGroup(string id) { }

	internal static bool get_CanRequestPermissionToPost() { }

	public static bool get_IgnoringBatteryOptimizations() { }

	public static bool get_ShouldShowPermissionToPostRationale() { }

	public static PermissionStatus get_UserPermissionToPost() { }

	public static bool get_UsingExactScheduling() { }

	public static AndroidNotificationIntentData GetLastNotificationIntent() { }

	public static AndroidNotificationChannel GetNotificationChannel(string channelId) { }

	public static AndroidNotificationChannel[] GetNotificationChannels() { }

	internal static AndroidNotificationIntentData GetNotificationData(AndroidJavaObject notificationObj) { }

	public static bool Initialize() { }

	public static void OpenNotificationSettings(string channelId = null) { }

	internal static void ReceivedNotificationCallback(AndroidJavaObject notification) { }

	public static void RegisterNotificationChannel(AndroidNotificationChannel channel) { }

	public static void RegisterNotificationChannelGroup(AndroidNotificationChannelGroup group) { }

	[CompilerGenerated]
	public static void remove_OnNotificationReceived(NotificationReceivedCallback value) { }

	public static void RequestExactScheduling() { }

	public static void RequestIgnoreBatteryOptimizations() { }

	private static int ScheduleNotification(AndroidJavaObject notificationBuilder, bool customized) { }

	public static void SendNotification(AndroidJavaObject notificationBuilder) { }

	public static int SendNotification(AndroidNotification notification, string channelId) { }

	public static void SendNotification(AndroidJavaObject notificationBuilder, out int id) { }

	public static void SendNotificationWithExplicitID(AndroidNotification notification, string channelId, int id) { }

	internal static void SetPostPermissionSetting(PermissionStatus status) { }

	private static void StartActionForThisPackage(string action) { }

	public static void UpdateScheduledNotification(int id, AndroidNotification notification, string channelId) { }

}


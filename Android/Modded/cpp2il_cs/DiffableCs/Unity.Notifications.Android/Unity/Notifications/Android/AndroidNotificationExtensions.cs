namespace Unity.Notifications.Android;

[Extension]
internal static class AndroidNotificationExtensions
{

	[Extension]
	public static Color ToColor(int color) { }

	[Extension]
	public static DateTime ToDatetime(long dateTime) { }

	[Extension]
	public static GroupAlertBehaviours ToGroupAlertBehaviours(int groupAlertBehaviour) { }

	[Extension]
	public static Importance ToImportance(int importance) { }

	[Extension]
	public static int ToInt(Nullable<Color> color) { }

	[Extension]
	public static LockScreenVisibility ToLockScreenVisibility(int lockscreenVisibility) { }

	[Extension]
	public static long ToLong(DateTime dateTime) { }

	[Extension]
	public static long ToLong(Nullable<TimeSpan> timeSpan) { }

	[Extension]
	public static NotificationStyle ToNotificationStyle(int notificationStyle) { }

	[Extension]
	public static TimeSpan ToTimeSpan(long timeSpan) { }

}


namespace Unity.Notifications.Android;

internal struct NotificationBuilderJni
{
	private IntPtr getExtras; //Field offset: 0x0
	private IntPtr setContentTitle; //Field offset: 0x8
	private IntPtr setContentText; //Field offset: 0x10
	private IntPtr setAutoCancel; //Field offset: 0x18
	private IntPtr setNumber; //Field offset: 0x20
	private IntPtr setStyle; //Field offset: 0x28
	private IntPtr setWhen; //Field offset: 0x30
	private IntPtr setGroup; //Field offset: 0x38
	private IntPtr setGroupSummary; //Field offset: 0x40
	private IntPtr setSortKey; //Field offset: 0x48
	private IntPtr setShowWhen; //Field offset: 0x50

	public void CollectJni() { }

	public AndroidJavaObject GetExtras(AndroidJavaObject builder) { }

	public void SetAutoCancel(AndroidJavaObject builder, bool shouldAutoCancel) { }

	public void SetContentText(AndroidJavaObject builder, string text) { }

	public void SetContentTitle(AndroidJavaObject builder, string title) { }

	public void SetGroup(AndroidJavaObject builder, string group) { }

	public void SetGroupSummary(AndroidJavaObject builder, bool groupSummary) { }

	public void SetNumber(AndroidJavaObject builder, int number) { }

	public void SetShowWhen(AndroidJavaObject builder, bool showTimestamp) { }

	public void SetSortKey(AndroidJavaObject builder, string sortKey) { }

	public void SetStyle(AndroidJavaObject builder, AndroidJavaObject style) { }

	public void SetWhen(AndroidJavaObject builder, long timestamp) { }

}


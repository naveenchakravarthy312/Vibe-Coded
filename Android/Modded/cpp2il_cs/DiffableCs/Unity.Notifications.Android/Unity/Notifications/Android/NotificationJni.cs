namespace Unity.Notifications.Android;

internal struct NotificationJni
{
	public AndroidJavaObject EXTRA_TITLE; //Field offset: 0x0
	public AndroidJavaObject EXTRA_TEXT; //Field offset: 0x8
	public AndroidJavaObject EXTRA_SHOW_CHRONOMETER; //Field offset: 0x10
	public AndroidJavaObject EXTRA_BIG_TEXT; //Field offset: 0x18
	public AndroidJavaObject EXTRA_SHOW_WHEN; //Field offset: 0x20
	public int FLAG_AUTO_CANCEL; //Field offset: 0x28
	public int FLAG_GROUP_SUMMARY; //Field offset: 0x2C
	private IntPtr getGroup; //Field offset: 0x30
	private IntPtr getSortKey; //Field offset: 0x38
	private IntPtr extras; //Field offset: 0x40
	private IntPtr flags; //Field offset: 0x48
	private IntPtr number; //Field offset: 0x50
	private IntPtr when; //Field offset: 0x58

	private void CollectConstants(AndroidJavaClass clazz) { }

	private void CollectFields(AndroidJavaClass clazz) { }

	public void CollectJni() { }

	private void CollectMethods(AndroidJavaClass clazz) { }

	public AndroidJavaObject Extras(AndroidJavaObject notification) { }

	public int Flags(AndroidJavaObject notification) { }

	public string GetGroup(AndroidJavaObject notification) { }

	public string GetSortKey(AndroidJavaObject notification) { }

	public int Number(AndroidJavaObject notification) { }

	internal long When(AndroidJavaObject notification) { }

}


namespace Unity.Notifications.Android;

internal class NotificationCallback : AndroidJavaProxy
{

	public NotificationCallback() { }

	public virtual AndroidJavaObject Invoke(string methodName, AndroidJavaObject[] args) { }

	public void onSentNotification(AndroidJavaObject notification) { }

}


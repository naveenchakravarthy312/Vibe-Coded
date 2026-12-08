namespace Firebase.Messaging;

public static class FirebaseMessaging
{

	public static event EventHandler<MessageReceivedEventArgs> MessageReceived
	{
		 add { } //Length: 84
		 remove { } //Length: 84
	}

	public static event EventHandler<TokenReceivedEventArgs> TokenReceived
	{
		 add { } //Length: 84
		 remove { } //Length: 84
	}

	public static bool DeliveryMetricsExportedToBigQueryEnabled
	{
		 get { } //Length: 76
		 set { } //Length: 84
	}

	public static bool TokenRegistrationOnInitEnabled
	{
		 get { } //Length: 76
		 set { } //Length: 84
	}

	public static void add_MessageReceived(EventHandler<MessageReceivedEventArgs> value) { }

	public static void add_TokenReceived(EventHandler<TokenReceivedEventArgs> value) { }

	public static Task DeleteTokenAsync() { }

	public static bool get_DeliveryMetricsExportedToBigQueryEnabled() { }

	public static bool get_TokenRegistrationOnInitEnabled() { }

	public static Task<String> GetTokenAsync() { }

	public static void remove_MessageReceived(EventHandler<MessageReceivedEventArgs> value) { }

	public static void remove_TokenReceived(EventHandler<TokenReceivedEventArgs> value) { }

	public static Task RequestPermissionAsync() { }

	public static void set_DeliveryMetricsExportedToBigQueryEnabled(bool value) { }

	public static void set_TokenRegistrationOnInitEnabled(bool value) { }

	public static Task SubscribeAsync(string topic) { }

	public static Task UnsubscribeAsync(string topic) { }

}


namespace Firebase.Messaging;

internal class FirebaseMessagingInternalPINVOKE
{
	internal class SWIGExceptionHelper
	{
		internal sealed class ExceptionArgumentDelegate : MulticastDelegate
		{

			public ExceptionArgumentDelegate(object object, IntPtr method) { }

			public override IAsyncResult BeginInvoke(string message, string paramName, AsyncCallback callback, object object) { }

			public override void EndInvoke(IAsyncResult result) { }

			public override void Invoke(string message, string paramName) { }

		}

		internal sealed class ExceptionDelegate : MulticastDelegate
		{

			public ExceptionDelegate(object object, IntPtr method) { }

			public override IAsyncResult BeginInvoke(string message, AsyncCallback callback, object object) { }

			public override void EndInvoke(IAsyncResult result) { }

			public override void Invoke(string message) { }

		}

		private static ExceptionDelegate applicationDelegate; //Field offset: 0x0
		private static ExceptionDelegate arithmeticDelegate; //Field offset: 0x8
		private static ExceptionDelegate divideByZeroDelegate; //Field offset: 0x10
		private static ExceptionDelegate indexOutOfRangeDelegate; //Field offset: 0x18
		private static ExceptionDelegate invalidCastDelegate; //Field offset: 0x20
		private static ExceptionDelegate invalidOperationDelegate; //Field offset: 0x28
		private static ExceptionDelegate ioDelegate; //Field offset: 0x30
		private static ExceptionDelegate nullReferenceDelegate; //Field offset: 0x38
		private static ExceptionDelegate outOfMemoryDelegate; //Field offset: 0x40
		private static ExceptionDelegate overflowDelegate; //Field offset: 0x48
		private static ExceptionDelegate systemDelegate; //Field offset: 0x50
		private static ExceptionArgumentDelegate argumentDelegate; //Field offset: 0x58
		private static ExceptionArgumentDelegate argumentNullDelegate; //Field offset: 0x60
		private static ExceptionArgumentDelegate argumentOutOfRangeDelegate; //Field offset: 0x68

		private static SWIGExceptionHelper() { }

		public SWIGExceptionHelper() { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingApplicationException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionArgumentDelegate))]
		private static void SetPendingArgumentException(string message, string paramName) { }

		[MonoPInvokeCallback(typeof(ExceptionArgumentDelegate))]
		private static void SetPendingArgumentNullException(string message, string paramName) { }

		[MonoPInvokeCallback(typeof(ExceptionArgumentDelegate))]
		private static void SetPendingArgumentOutOfRangeException(string message, string paramName) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingArithmeticException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingDivideByZeroException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingIndexOutOfRangeException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingInvalidCastException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingInvalidOperationException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingIOException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingNullReferenceException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingOutOfMemoryException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingOverflowException(string message) { }

		[MonoPInvokeCallback(typeof(ExceptionDelegate))]
		private static void SetPendingSystemException(string message) { }

		internal static void SWIGRegisterExceptionCallbacks_FirebaseMessagingInternal(ExceptionDelegate applicationDelegate, ExceptionDelegate arithmeticDelegate, ExceptionDelegate divideByZeroDelegate, ExceptionDelegate indexOutOfRangeDelegate, ExceptionDelegate invalidCastDelegate, ExceptionDelegate invalidOperationDelegate, ExceptionDelegate ioDelegate, ExceptionDelegate nullReferenceDelegate, ExceptionDelegate outOfMemoryDelegate, ExceptionDelegate overflowDelegate, ExceptionDelegate systemExceptionDelegate) { }

		internal static void SWIGRegisterExceptionCallbacksArgument_FirebaseMessagingInternal(ExceptionArgumentDelegate argumentDelegate, ExceptionArgumentDelegate argumentNullDelegate, ExceptionArgumentDelegate argumentOutOfRangeDelegate) { }

	}

	internal class SWIGPendingException
	{
		[ThreadStatic]
		private static Exception pendingException; //Field offset: 0x80000000
		private static int numExceptionsPending; //Field offset: 0x0
		private static object exceptionsLock; //Field offset: 0x8

		public static bool Pending
		{
			 get { } //Length: 136
		}

		private static SWIGPendingException() { }

		public SWIGPendingException() { }

		public static bool get_Pending() { }

		public static Exception Retrieve() { }

		public static void Set(Exception e) { }

	}

	internal class SWIGStringHelper
	{
		internal sealed class SWIGStringDelegate : MulticastDelegate
		{

			public SWIGStringDelegate(object object, IntPtr method) { }

			public override IAsyncResult BeginInvoke(string message, AsyncCallback callback, object object) { }

			public override string EndInvoke(IAsyncResult result) { }

			public override string Invoke(string message) { }

		}

		private static SWIGStringDelegate stringDelegate; //Field offset: 0x0

		private static SWIGStringHelper() { }

		public SWIGStringHelper() { }

		[MonoPInvokeCallback(typeof(SWIGStringDelegate))]
		private static string CreateString(string cString) { }

		internal static void SWIGRegisterStringCallback_FirebaseMessagingInternal(SWIGStringDelegate stringDelegate) { }

	}

	protected static SWIGExceptionHelper swigExceptionHelper; //Field offset: 0x0
	protected static SWIGStringHelper swigStringHelper; //Field offset: 0x8

	private static FirebaseMessagingInternalPINVOKE() { }

	public FirebaseMessagingInternalPINVOKE() { }

	public static string AndroidNotificationParamsInternal_channel_id_get(HandleRef jarg1) { }

	internal static void delete_AndroidNotificationParamsInternal(HandleRef jarg1) { }

	internal static void delete_FirebaseMessageInternal(HandleRef jarg1) { }

	internal static void delete_FirebaseNotificationInternal(HandleRef jarg1) { }

	internal static void delete_MessagingOptionsInternal(HandleRef jarg1) { }

	public static IntPtr DeleteToken() { }

	public static bool DeliveryMetricsExportToBigQueryEnabled() { }

	public static void ExportFix() { }

	public static string FirebaseMessageInternal_collapse_key_get(HandleRef jarg1) { }

	public static IntPtr FirebaseMessageInternal_data_get(HandleRef jarg1) { }

	public static string FirebaseMessageInternal_error_description_get(HandleRef jarg1) { }

	public static string FirebaseMessageInternal_error_get(HandleRef jarg1) { }

	public static string FirebaseMessageInternal_from_get(HandleRef jarg1) { }

	public static string FirebaseMessageInternal_link_get(HandleRef jarg1) { }

	public static string FirebaseMessageInternal_message_id_get(HandleRef jarg1) { }

	public static string FirebaseMessageInternal_message_type_get(HandleRef jarg1) { }

	public static IntPtr FirebaseMessageInternal_notification_get(HandleRef jarg1) { }

	public static bool FirebaseMessageInternal_notification_opened_get(HandleRef jarg1) { }

	public static string FirebaseMessageInternal_original_priority_get(HandleRef jarg1) { }

	public static string FirebaseMessageInternal_priority_get(HandleRef jarg1) { }

	public static IntPtr FirebaseMessageInternal_raw_data_get(HandleRef jarg1) { }

	public static long FirebaseMessageInternal_sent_time_get(HandleRef jarg1) { }

	public static int FirebaseMessageInternal_time_to_live_get(HandleRef jarg1) { }

	public static string FirebaseMessageInternal_to_get(HandleRef jarg1) { }

	public static IntPtr FirebaseNotificationInternal_android_get(HandleRef jarg1) { }

	public static string FirebaseNotificationInternal_badge_get(HandleRef jarg1) { }

	public static string FirebaseNotificationInternal_body_get(HandleRef jarg1) { }

	public static IntPtr FirebaseNotificationInternal_body_loc_args_get(HandleRef jarg1) { }

	public static string FirebaseNotificationInternal_body_loc_key_get(HandleRef jarg1) { }

	public static string FirebaseNotificationInternal_click_action_get(HandleRef jarg1) { }

	public static string FirebaseNotificationInternal_color_get(HandleRef jarg1) { }

	public static string FirebaseNotificationInternal_icon_get(HandleRef jarg1) { }

	public static string FirebaseNotificationInternal_sound_get(HandleRef jarg1) { }

	public static string FirebaseNotificationInternal_tag_get(HandleRef jarg1) { }

	public static string FirebaseNotificationInternal_title_get(HandleRef jarg1) { }

	public static IntPtr FirebaseNotificationInternal_title_loc_args_get(HandleRef jarg1) { }

	public static string FirebaseNotificationInternal_title_loc_key_get(HandleRef jarg1) { }

	public static IntPtr GetToken() { }

	public static bool IsTokenRegistrationOnInitEnabled() { }

	public static bool MessagingOptionsInternal_suppress_notification_permission_prompt_get(HandleRef jarg1) { }

	public static void MessagingOptionsInternal_suppress_notification_permission_prompt_set(HandleRef jarg1, bool jarg2) { }

	internal static IntPtr new_AndroidNotificationParamsInternal() { }

	internal static IntPtr new_FirebaseMessageInternal() { }

	internal static IntPtr new_FirebaseNotificationInternal() { }

	internal static IntPtr new_MessagingOptionsInternal() { }

	public static IntPtr RequestPermission() { }

	public static void SendPendingEvents() { }

	public static void SetDeliveryMetricsExportToBigQuery(bool jarg1) { }

	public static void SetListenerCallbacks(MessageReceivedDelegate jarg1, TokenReceivedDelegate jarg2) { }

	public static void SetListenerCallbacksEnabled(bool jarg1, bool jarg2) { }

	public static void SetTokenRegistrationOnInitEnabled(bool jarg1) { }

	public static IntPtr Subscribe(string jarg1) { }

	public static IntPtr Unsubscribe(string jarg1) { }

}


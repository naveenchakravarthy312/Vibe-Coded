namespace Firebase.RemoteConfig;

internal class RemoteConfigUtilPINVOKE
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

		public static void SWIGRegisterExceptionCallbacks_RemoteConfigUtil(ExceptionDelegate applicationDelegate, ExceptionDelegate arithmeticDelegate, ExceptionDelegate divideByZeroDelegate, ExceptionDelegate indexOutOfRangeDelegate, ExceptionDelegate invalidCastDelegate, ExceptionDelegate invalidOperationDelegate, ExceptionDelegate ioDelegate, ExceptionDelegate nullReferenceDelegate, ExceptionDelegate outOfMemoryDelegate, ExceptionDelegate overflowDelegate, ExceptionDelegate systemExceptionDelegate) { }

		public static void SWIGRegisterExceptionCallbacksArgument_RemoteConfigUtil(ExceptionArgumentDelegate argumentDelegate, ExceptionArgumentDelegate argumentNullDelegate, ExceptionArgumentDelegate argumentOutOfRangeDelegate) { }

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

		public static void SWIGRegisterStringCallback_RemoteConfigUtil(SWIGStringDelegate stringDelegate) { }

	}

	protected static SWIGExceptionHelper swigExceptionHelper; //Field offset: 0x0
	protected static SWIGStringHelper swigStringHelper; //Field offset: 0x8

	private static RemoteConfigUtilPINVOKE() { }

	public RemoteConfigUtilPINVOKE() { }

	public static ulong ConfigInfoInternal_fetch_time_get(HandleRef jarg1) { }

	public static void ConfigInfoInternal_fetch_time_set(HandleRef jarg1, ulong jarg2) { }

	public static int ConfigInfoInternal_last_fetch_failure_reason_get(HandleRef jarg1) { }

	public static void ConfigInfoInternal_last_fetch_failure_reason_set(HandleRef jarg1, int jarg2) { }

	public static int ConfigInfoInternal_last_fetch_status_get(HandleRef jarg1) { }

	public static void ConfigInfoInternal_last_fetch_status_set(HandleRef jarg1, int jarg2) { }

	public static ulong ConfigInfoInternal_throttled_end_time_get(HandleRef jarg1) { }

	public static void ConfigInfoInternal_throttled_end_time_set(HandleRef jarg1, ulong jarg2) { }

	public static ulong ConfigSettingsInternal_fetch_timeout_in_milliseconds_get(HandleRef jarg1) { }

	public static void ConfigSettingsInternal_fetch_timeout_in_milliseconds_set(HandleRef jarg1, ulong jarg2) { }

	public static ulong ConfigSettingsInternal_minimum_fetch_interval_in_milliseconds_get(HandleRef jarg1) { }

	public static void ConfigSettingsInternal_minimum_fetch_interval_in_milliseconds_set(HandleRef jarg1, ulong jarg2) { }

	public static IntPtr ConfigUpdateInternal_updated_keys_get(HandleRef jarg1) { }

	public static void ConfigUpdateInternal_updated_keys_set(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr ConfigValueInternal_data_get(HandleRef jarg1) { }

	public static void ConfigValueInternal_data_set(HandleRef jarg1, HandleRef jarg2) { }

	public static int ConfigValueInternal_source_get(HandleRef jarg1) { }

	public static void ConfigValueInternal_source_set(HandleRef jarg1, int jarg2) { }

	internal static void delete_ConfigInfoInternal(HandleRef jarg1) { }

	internal static void delete_ConfigSettingsInternal(HandleRef jarg1) { }

	internal static void delete_ConfigUpdateInternal(HandleRef jarg1) { }

	internal static void delete_ConfigValueInternal(HandleRef jarg1) { }

	internal static void delete_FirebaseRemoteConfigInternal(HandleRef jarg1) { }

	public static void delete_Future_ConfigInfo(HandleRef jarg1) { }

	public static void ExportFix() { }

	public static IntPtr FirebaseRemoteConfigInternal_Activate(HandleRef jarg1) { }

	public static IntPtr FirebaseRemoteConfigInternal_App_get(HandleRef jarg1) { }

	public static IntPtr FirebaseRemoteConfigInternal_EnsureInitialized(HandleRef jarg1) { }

	public static IntPtr FirebaseRemoteConfigInternal_Fetch__SWIG_0(HandleRef jarg1) { }

	public static IntPtr FirebaseRemoteConfigInternal_Fetch__SWIG_1(HandleRef jarg1, ulong jarg2) { }

	public static IntPtr FirebaseRemoteConfigInternal_FetchAndActivate(HandleRef jarg1) { }

	public static IntPtr FirebaseRemoteConfigInternal_GetConfigSettings(HandleRef jarg1) { }

	public static IntPtr FirebaseRemoteConfigInternal_GetInfo(HandleRef jarg1) { }

	internal static IntPtr FirebaseRemoteConfigInternal_GetInstanceInternal(HandleRef jarg1) { }

	public static IntPtr FirebaseRemoteConfigInternal_GetKeys(HandleRef jarg1) { }

	public static IntPtr FirebaseRemoteConfigInternal_GetKeysByPrefix(HandleRef jarg1, string jarg2) { }

	internal static IntPtr FirebaseRemoteConfigInternal_GetValueInternal(HandleRef jarg1, string jarg2) { }

	internal static void FirebaseRemoteConfigInternal_ReleaseReferenceInternal(HandleRef jarg1) { }

	public static IntPtr FirebaseRemoteConfigInternal_SetConfigSettings(HandleRef jarg1, HandleRef jarg2) { }

	internal static IntPtr FirebaseRemoteConfigInternal_SetDefaultsInternal(HandleRef jarg1, HandleRef jarg2) { }

	public static IntPtr Future_ConfigInfo_GetResult(HandleRef jarg1) { }

	public static void Future_ConfigInfo_SWIG_FreeCompletionData(IntPtr jarg1) { }

	public static IntPtr Future_ConfigInfo_SWIG_OnCompletion(HandleRef jarg1, SWIG_CompletionDelegate jarg2, int jarg3) { }

	public static IntPtr Future_ConfigInfo_SWIGUpcast(IntPtr jarg1) { }

	public static ulong kDefaultCacheExpiration_get() { }

	public static ulong kDefaultTimeoutInMilliseconds_get() { }

	internal static IntPtr new_ConfigInfoInternal() { }

	internal static IntPtr new_ConfigSettingsInternal() { }

	internal static IntPtr new_ConfigUpdateInternal() { }

	internal static IntPtr new_ConfigValueInternal() { }

	public static IntPtr new_Future_ConfigInfo() { }

	public static void SetConfigUpdateCallback(HandleRef jarg1, ConfigUpdateDelegate jarg2) { }

}


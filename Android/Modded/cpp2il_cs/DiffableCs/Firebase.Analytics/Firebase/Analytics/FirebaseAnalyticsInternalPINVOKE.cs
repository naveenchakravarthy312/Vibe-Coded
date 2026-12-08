namespace Firebase.Analytics;

internal class FirebaseAnalyticsInternalPINVOKE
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

		internal static void SWIGRegisterExceptionCallbacks_FirebaseAnalyticsInternal(ExceptionDelegate applicationDelegate, ExceptionDelegate arithmeticDelegate, ExceptionDelegate divideByZeroDelegate, ExceptionDelegate indexOutOfRangeDelegate, ExceptionDelegate invalidCastDelegate, ExceptionDelegate invalidOperationDelegate, ExceptionDelegate ioDelegate, ExceptionDelegate nullReferenceDelegate, ExceptionDelegate outOfMemoryDelegate, ExceptionDelegate overflowDelegate, ExceptionDelegate systemExceptionDelegate) { }

		internal static void SWIGRegisterExceptionCallbacksArgument_FirebaseAnalyticsInternal(ExceptionArgumentDelegate argumentDelegate, ExceptionArgumentDelegate argumentNullDelegate, ExceptionArgumentDelegate argumentOutOfRangeDelegate) { }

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

		internal static void SWIGRegisterStringCallback_FirebaseAnalyticsInternal(SWIGStringDelegate stringDelegate) { }

	}

	protected static SWIGExceptionHelper swigExceptionHelper; //Field offset: 0x0
	protected static SWIGStringHelper swigStringHelper; //Field offset: 0x8

	private static FirebaseAnalyticsInternalPINVOKE() { }

	public FirebaseAnalyticsInternalPINVOKE() { }

	public static void delete_Future_LongLong(HandleRef jarg1) { }

	public static void delete_IntIntMap(HandleRef jarg1) { }

	public static void ExportFix() { }

	public static long Future_LongLong_GetResult(HandleRef jarg1) { }

	public static void Future_LongLong_SWIG_FreeCompletionData(IntPtr jarg1) { }

	public static IntPtr Future_LongLong_SWIG_OnCompletion(HandleRef jarg1, SWIG_CompletionDelegate jarg2, int jarg3) { }

	public static IntPtr Future_LongLong_SWIGUpcast(IntPtr jarg1) { }

	public static IntPtr GetAnalyticsInstanceId() { }

	public static IntPtr GetSessionId() { }

	public static void InitiateOnDeviceConversionMeasurementWithEmailAddress(string jarg1) { }

	public static void InitiateOnDeviceConversionMeasurementWithHashedEmailAddress(HandleRef jarg1) { }

	public static void InitiateOnDeviceConversionMeasurementWithHashedPhoneNumber(HandleRef jarg1) { }

	public static void InitiateOnDeviceConversionMeasurementWithPhoneNumber(string jarg1) { }

	public static void IntIntMap_Add(HandleRef jarg1, int jarg2, int jarg3) { }

	public static void IntIntMap_Clear(HandleRef jarg1) { }

	public static bool IntIntMap_ContainsKey(HandleRef jarg1, int jarg2) { }

	public static IntPtr IntIntMap_create_iterator_begin(HandleRef jarg1) { }

	public static void IntIntMap_destroy_iterator(HandleRef jarg1, IntPtr jarg2) { }

	public static bool IntIntMap_empty(HandleRef jarg1) { }

	public static int IntIntMap_get_next_key(HandleRef jarg1, IntPtr jarg2) { }

	public static int IntIntMap_getitem(HandleRef jarg1, int jarg2) { }

	public static bool IntIntMap_Remove(HandleRef jarg1, int jarg2) { }

	public static void IntIntMap_setitem(HandleRef jarg1, int jarg2, int jarg3) { }

	public static uint IntIntMap_size(HandleRef jarg1) { }

	public static void LogEvent__SWIG_0(string jarg1, string jarg2, string jarg3) { }

	public static void LogEvent__SWIG_1(string jarg1, string jarg2, double jarg3) { }

	public static void LogEvent__SWIG_2(string jarg1, string jarg2, long jarg3) { }

	public static void LogEvent__SWIG_3(string jarg1, string jarg2, int jarg3) { }

	public static void LogEvent__SWIG_4(string jarg1) { }

	public static void LogEvent__SWIG_5(string jarg1, HandleRef jarg2, HandleRef jarg3) { }

	public static IntPtr new_Future_LongLong() { }

	public static IntPtr new_IntIntMap__SWIG_0() { }

	public static IntPtr new_IntIntMap__SWIG_1(HandleRef jarg1) { }

	public static void ResetAnalyticsData() { }

	public static void SetAnalyticsCollectionEnabled(bool jarg1) { }

	public static void SetConsentWithInts(HandleRef jarg1) { }

	public static void SetSessionTimeoutDuration(long jarg1) { }

	public static void SetUserId(string jarg1) { }

	public static void SetUserProperty(string jarg1, string jarg2) { }

}


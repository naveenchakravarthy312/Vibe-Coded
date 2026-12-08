namespace UnityEngine.Networking;

[NativeHeader("Modules/UnityWebRequest/Public/UnityWebRequest.h")]
public class UnityWebRequest : IDisposable
{
	public static class BindingsMarshaller
	{

		public static IntPtr ConvertToNative(UnityWebRequest unityWebRequest) { }

	}

	internal enum Result
	{
		InProgress = 0,
		Success = 1,
		ConnectionError = 2,
		ProtocolError = 3,
		DataProcessingError = 4,
	}

	public enum UnityWebRequestError
	{
		OK = 0,
		OKCached = 1,
		Unknown = 2,
		SDKError = 3,
		UnsupportedProtocol = 4,
		MalformattedUrl = 5,
		CannotResolveProxy = 6,
		CannotResolveHost = 7,
		CannotConnectToHost = 8,
		AccessDenied = 9,
		GenericHttpError = 10,
		WriteError = 11,
		ReadError = 12,
		OutOfMemory = 13,
		Timeout = 14,
		HTTPPostError = 15,
		SSLCannotConnect = 16,
		Aborted = 17,
		TooManyRedirects = 18,
		ReceivedNoData = 19,
		SSLNotSupported = 20,
		FailedToSendData = 21,
		FailedToReceiveData = 22,
		SSLCertificateError = 23,
		SSLCipherNotAvailable = 24,
		SSLCACertError = 25,
		UnrecognizedContentEncoding = 26,
		LoginFailed = 27,
		SSLShutdownFailed = 28,
		RedirectLimitInvalid = 29,
		InvalidRedirect = 30,
		CannotModifyRequest = 31,
		HeaderNameContainsInvalidCharacters = 32,
		HeaderValueContainsInvalidCharacters = 33,
		CannotOverrideSystemHeaders = 34,
		AlreadySent = 35,
		InvalidMethod = 36,
		NotImplemented = 37,
		NoInternetConnection = 38,
		DataProcessingError = 39,
		InsecureConnectionNotAllowed = 40,
	}

	public enum UnityWebRequestMethod
	{
		Get = 0,
		Post = 1,
		Put = 2,
		Head = 3,
		Custom = 4,
	}

	internal IntPtr m_Ptr; //Field offset: 0x10
	internal DownloadHandler m_DownloadHandler; //Field offset: 0x18
	internal UploadHandler m_UploadHandler; //Field offset: 0x20
	internal CertificateHandler m_CertificateHandler; //Field offset: 0x28
	internal Uri m_Uri; //Field offset: 0x30
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private bool <disposeCertificateHandlerOnDispose>k__BackingField; //Field offset: 0x38
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private bool <disposeDownloadHandlerOnDispose>k__BackingField; //Field offset: 0x39
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private bool <disposeUploadHandlerOnDispose>k__BackingField; //Field offset: 0x3A

	public CertificateHandler certificateHandler
	{
		 get { } //Length: 8
	}

	public bool disposeCertificateHandlerOnDispose
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public bool disposeDownloadHandlerOnDispose
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public bool disposeUploadHandlerOnDispose
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public DownloadHandler downloadHandler
	{
		 get { } //Length: 8
		 set { } //Length: 200
	}

	public float downloadProgress
	{
		 get { } //Length: 52
	}

	public string error
	{
		 get { } //Length: 192
	}

	public bool isDone
	{
		 get { } //Length: 24
	}

	[Obsolete("UnityWebRequest.isHttpError is deprecated. Use (UnityWebRequest.result == UnityWebRequest.Result.ProtocolError) instead.", False)]
	public bool isHttpError
	{
		 get { } //Length: 24
	}

	public bool isModifiable
	{
		[NativeMethod("IsModifiable")]
		 get { } //Length: 80
	}

	[Obsolete("UnityWebRequest.isNetworkError is deprecated. Use (UnityWebRequest.result == UnityWebRequest.Result.ConnectionError) instead.", False)]
	public bool isNetworkError
	{
		 get { } //Length: 24
	}

	public string method
	{
		 set { } //Length: 392
	}

	public long responseCode
	{
		 get { } //Length: 80
	}

	public Result result
	{
		[NativeMethod("GetResult")]
		 get { } //Length: 80
	}

	public int timeout
	{
		 set { } //Length: 268
	}

	public UploadHandler uploadHandler
	{
		 get { } //Length: 8
		 set { } //Length: 200
	}

	public Uri uri
	{
		 set { } //Length: 240
	}

	public string url
	{
		 get { } //Length: 4
		 set { } //Length: 136
	}

	public UnityWebRequest(string url, string method, DownloadHandler downloadHandler, UploadHandler uploadHandler) { }

	public UnityWebRequest(Uri uri, string method, DownloadHandler downloadHandler, UploadHandler uploadHandler) { }

	public UnityWebRequest(Uri uri, string method) { }

	public UnityWebRequest(string url, string method) { }

	public UnityWebRequest(string url) { }

	[NativeMethod(IsThreadSafe = True)]
	public void Abort() { }

	private static void Abort_Injected(IntPtr _unity_self) { }

	[NativeThrows]
	internal UnityWebRequestAsyncOperation BeginWebRequest() { }

	private static IntPtr BeginWebRequest_Injected(IntPtr _unity_self) { }

	[NativeThrows]
	internal static IntPtr Create() { }

	public static UnityWebRequest Delete(Uri uri) { }

	public override void Dispose() { }

	private void DisposeHandlers() { }

	public static string EscapeURL(string s, Encoding e) { }

	protected virtual void Finalize() { }

	public static Byte[] GenerateBoundary() { }

	public static UnityWebRequest Get(Uri uri) { }

	public static UnityWebRequest Get(string uri) { }

	public CertificateHandler get_certificateHandler() { }

	[CompilerGenerated]
	public bool get_disposeCertificateHandlerOnDispose() { }

	[CompilerGenerated]
	public bool get_disposeDownloadHandlerOnDispose() { }

	[CompilerGenerated]
	public bool get_disposeUploadHandlerOnDispose() { }

	public DownloadHandler get_downloadHandler() { }

	public float get_downloadProgress() { }

	public string get_error() { }

	public bool get_isDone() { }

	public bool get_isHttpError() { }

	[NativeMethod("IsModifiable")]
	public bool get_isModifiable() { }

	private static bool get_isModifiable_Injected(IntPtr _unity_self) { }

	public bool get_isNetworkError() { }

	public long get_responseCode() { }

	private static long get_responseCode_Injected(IntPtr _unity_self) { }

	[NativeMethod("GetResult")]
	public Result get_result() { }

	private static Result get_result_Injected(IntPtr _unity_self) { }

	public UploadHandler get_uploadHandler() { }

	public string get_url() { }

	private float GetDownloadProgress() { }

	private static float GetDownloadProgress_Injected(IntPtr _unity_self) { }

	private UnityWebRequestError GetError() { }

	private static UnityWebRequestError GetError_Injected(IntPtr _unity_self) { }

	[VisibleToOtherModules]
	internal static string GetHTTPStatusString(long responseCode) { }

	private static void GetHTTPStatusString_Injected(long responseCode, out ManagedSpanWrapper ret) { }

	private string GetUrl() { }

	private static void GetUrl_Injected(IntPtr _unity_self, out ManagedSpanWrapper ret) { }

	[NativeConditional("ENABLE_UNITYWEBREQUEST")]
	[NativeMethod(IsThreadSafe = True)]
	private static string GetWebErrorString(UnityWebRequestError err) { }

	private static void GetWebErrorString_Injected(UnityWebRequestError err, out ManagedSpanWrapper ret) { }

	public static UnityWebRequest Head(string uri) { }

	internal void InternalDestroy() { }

	internal void InternalSetCustomMethod(string customMethodName) { }

	private void InternalSetDefaults() { }

	internal void InternalSetMethod(UnityWebRequestMethod methodType) { }

	[NativeMethod("SetRequestHeader")]
	internal UnityWebRequestError InternalSetRequestHeader(string name, string value) { }

	private static UnityWebRequestError InternalSetRequestHeader_Injected(IntPtr _unity_self, ref ManagedSpanWrapper name, ref ManagedSpanWrapper value) { }

	private void InternalSetUrl(string url) { }

	private bool IsExecuting() { }

	private static bool IsExecuting_Injected(IntPtr _unity_self) { }

	public static UnityWebRequest Post(string uri, List<IMultipartFormSection> multipartFormSections, Byte[] boundary) { }

	public static UnityWebRequest Post(string uri, List<IMultipartFormSection> multipartFormSections) { }

	[NativeMethod(IsThreadSafe = True)]
	private void Release() { }

	private static void Release_Injected(IntPtr _unity_self) { }

	public UnityWebRequestAsyncOperation SendWebRequest() { }

	public static Byte[] SerializeFormSections(List<IMultipartFormSection> multipartFormSections, Byte[] boundary) { }

	[CompilerGenerated]
	public void set_disposeCertificateHandlerOnDispose(bool value) { }

	[CompilerGenerated]
	public void set_disposeDownloadHandlerOnDispose(bool value) { }

	[CompilerGenerated]
	public void set_disposeUploadHandlerOnDispose(bool value) { }

	public void set_downloadHandler(DownloadHandler value) { }

	public void set_method(string value) { }

	public void set_timeout(int value) { }

	public void set_uploadHandler(UploadHandler value) { }

	public void set_uri(Uri value) { }

	public void set_url(string value) { }

	private UnityWebRequestError SetCustomMethod(string customMethodName) { }

	private static UnityWebRequestError SetCustomMethod_Injected(IntPtr _unity_self, ref ManagedSpanWrapper customMethodName) { }

	private UnityWebRequestError SetDownloadHandler(DownloadHandler dh) { }

	private static UnityWebRequestError SetDownloadHandler_Injected(IntPtr _unity_self, IntPtr dh) { }

	private UnityWebRequestError SetMethod(UnityWebRequestMethod methodType) { }

	private static UnityWebRequestError SetMethod_Injected(IntPtr _unity_self, UnityWebRequestMethod methodType) { }

	public void SetRequestHeader(string name, string value) { }

	private UnityWebRequestError SetTimeoutMsec(int timeout) { }

	private static UnityWebRequestError SetTimeoutMsec_Injected(IntPtr _unity_self, int timeout) { }

	private UnityWebRequestError SetUploadHandler(UploadHandler uh) { }

	private static UnityWebRequestError SetUploadHandler_Injected(IntPtr _unity_self, IntPtr uh) { }

	private static void SetupPost(UnityWebRequest request, List<IMultipartFormSection> multipartFormSections, Byte[] boundary) { }

	private UnityWebRequestError SetUrl(string url) { }

	private static UnityWebRequestError SetUrl_Injected(IntPtr _unity_self, ref ManagedSpanWrapper url) { }

}


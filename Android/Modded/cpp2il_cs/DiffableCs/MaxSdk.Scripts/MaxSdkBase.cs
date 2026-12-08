//Type is in global namespace

public abstract class MaxSdkBase
{
	internal class AdInfo
	{
		[CompilerGenerated]
		private string <AdUnitIdentifier>k__BackingField; //Field offset: 0x10
		[CompilerGenerated]
		private string <AdFormat>k__BackingField; //Field offset: 0x18
		[CompilerGenerated]
		private string <NetworkName>k__BackingField; //Field offset: 0x20
		[CompilerGenerated]
		private string <NetworkPlacement>k__BackingField; //Field offset: 0x28
		[CompilerGenerated]
		private string <Placement>k__BackingField; //Field offset: 0x30
		[CompilerGenerated]
		private string <CreativeIdentifier>k__BackingField; //Field offset: 0x38
		[CompilerGenerated]
		private double <Revenue>k__BackingField; //Field offset: 0x40
		[CompilerGenerated]
		private string <RevenuePrecision>k__BackingField; //Field offset: 0x48
		[CompilerGenerated]
		private WaterfallInfo <WaterfallInfo>k__BackingField; //Field offset: 0x50
		[CompilerGenerated]
		private long <LatencyMillis>k__BackingField; //Field offset: 0x58
		[CompilerGenerated]
		private string <DspName>k__BackingField; //Field offset: 0x60

		public private string AdFormat
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private string AdUnitIdentifier
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private string CreativeIdentifier
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private string DspName
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private long LatencyMillis
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private string NetworkName
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private string NetworkPlacement
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private string Placement
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private double Revenue
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private string RevenuePrecision
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private WaterfallInfo WaterfallInfo
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public AdInfo(IDictionary<String, Object> adInfoDictionary) { }

		[CompilerGenerated]
		public string get_AdFormat() { }

		[CompilerGenerated]
		public string get_AdUnitIdentifier() { }

		[CompilerGenerated]
		public string get_CreativeIdentifier() { }

		[CompilerGenerated]
		public string get_DspName() { }

		[CompilerGenerated]
		public long get_LatencyMillis() { }

		[CompilerGenerated]
		public string get_NetworkName() { }

		[CompilerGenerated]
		public string get_NetworkPlacement() { }

		[CompilerGenerated]
		public string get_Placement() { }

		[CompilerGenerated]
		public double get_Revenue() { }

		[CompilerGenerated]
		public string get_RevenuePrecision() { }

		[CompilerGenerated]
		public WaterfallInfo get_WaterfallInfo() { }

		[CompilerGenerated]
		private void set_AdFormat(string value) { }

		[CompilerGenerated]
		private void set_AdUnitIdentifier(string value) { }

		[CompilerGenerated]
		private void set_CreativeIdentifier(string value) { }

		[CompilerGenerated]
		private void set_DspName(string value) { }

		[CompilerGenerated]
		private void set_LatencyMillis(long value) { }

		[CompilerGenerated]
		private void set_NetworkName(string value) { }

		[CompilerGenerated]
		private void set_NetworkPlacement(string value) { }

		[CompilerGenerated]
		private void set_Placement(string value) { }

		[CompilerGenerated]
		private void set_Revenue(double value) { }

		[CompilerGenerated]
		private void set_RevenuePrecision(string value) { }

		[CompilerGenerated]
		private void set_WaterfallInfo(WaterfallInfo value) { }

		public virtual string ToString() { }

	}

	internal class AdViewConfiguration
	{
		[CompilerGenerated]
		private AdViewPosition <Position>k__BackingField; //Field offset: 0x10
		[CompilerGenerated]
		private float <XCoordinate>k__BackingField; //Field offset: 0x14
		[CompilerGenerated]
		private float <YCoordinate>k__BackingField; //Field offset: 0x18
		[CompilerGenerated]
		private bool <IsAdaptive>k__BackingField; //Field offset: 0x1C
		[CompilerGenerated]
		private bool <UseCoordinates>k__BackingField; //Field offset: 0x1D

		public bool IsAdaptive
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			 set { } //Length: 8
		}

		public private AdViewPosition Position
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		internal bool UseCoordinates
		{
			[CompilerGenerated]
			internal get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private float XCoordinate
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private float YCoordinate
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public AdViewConfiguration(AdViewPosition position) { }

		public AdViewConfiguration(float x, float y) { }

		[CompilerGenerated]
		public bool get_IsAdaptive() { }

		[CompilerGenerated]
		public AdViewPosition get_Position() { }

		[CompilerGenerated]
		internal bool get_UseCoordinates() { }

		[CompilerGenerated]
		public float get_XCoordinate() { }

		[CompilerGenerated]
		public float get_YCoordinate() { }

		[CompilerGenerated]
		public void set_IsAdaptive(bool value) { }

		[CompilerGenerated]
		private void set_Position(AdViewPosition value) { }

		[CompilerGenerated]
		private void set_UseCoordinates(bool value) { }

		[CompilerGenerated]
		private void set_XCoordinate(float value) { }

		[CompilerGenerated]
		private void set_YCoordinate(float value) { }

	}

	internal enum AdViewPosition
	{
		TopLeft = 0,
		TopCenter = 1,
		TopRight = 2,
		Centered = 3,
		CenterLeft = 4,
		CenterRight = 5,
		BottomLeft = 6,
		BottomCenter = 7,
		BottomRight = 8,
	}

	[Obsolete("This API has been deprecated and will be removed in a future release. Please use AdViewPosition instead.")]
	internal enum BannerPosition
	{
		TopLeft = 0,
		TopCenter = 1,
		TopRight = 2,
		Centered = 3,
		CenterLeft = 4,
		CenterRight = 5,
		BottomLeft = 6,
		BottomCenter = 7,
		BottomRight = 8,
	}

	[Obsolete("This API has been deprecated and will be removed in a future release.")]
	internal enum ConsentDialogState
	{
		Unknown = 0,
		Applies = 1,
		DoesNotApply = 2,
	}

	internal enum ConsentFlowUserGeography
	{
		Unknown = 0,
		Gdpr = 1,
		Other = 2,
	}

	internal enum ErrorCode
	{
		Unspecified = -1,
		NoFill = 204,
		AdLoadFailed = -5001,
		AdDisplayFailed = -4205,
		NetworkError = -1000,
		NetworkTimeout = -1001,
		NoNetwork = -1009,
		FullscreenAdAlreadyShowing = -23,
		FullscreenAdNotReady = -24,
		FullscreenAdAlreadyLoading = -26,
		FullscreenAdLoadWhileShowing = -27,
		DontKeepActivitiesEnabled = -5602,
		InvalidAdUnitId = -5603,
	}

	internal class ErrorInfo
	{
		[CompilerGenerated]
		private ErrorCode <Code>k__BackingField; //Field offset: 0x10
		[CompilerGenerated]
		private string <Message>k__BackingField; //Field offset: 0x18
		[CompilerGenerated]
		private int <MediatedNetworkErrorCode>k__BackingField; //Field offset: 0x20
		[CompilerGenerated]
		private string <MediatedNetworkErrorMessage>k__BackingField; //Field offset: 0x28
		[CompilerGenerated]
		private string <AdLoadFailureInfo>k__BackingField; //Field offset: 0x30
		[CompilerGenerated]
		private WaterfallInfo <WaterfallInfo>k__BackingField; //Field offset: 0x38
		[CompilerGenerated]
		private long <LatencyMillis>k__BackingField; //Field offset: 0x40

		public private string AdLoadFailureInfo
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private ErrorCode Code
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private long LatencyMillis
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private int MediatedNetworkErrorCode
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private string MediatedNetworkErrorMessage
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private string Message
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private WaterfallInfo WaterfallInfo
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public ErrorInfo(IDictionary<String, Object> errorInfoDictionary) { }

		[CompilerGenerated]
		public string get_AdLoadFailureInfo() { }

		[CompilerGenerated]
		public ErrorCode get_Code() { }

		[CompilerGenerated]
		public long get_LatencyMillis() { }

		[CompilerGenerated]
		public int get_MediatedNetworkErrorCode() { }

		[CompilerGenerated]
		public string get_MediatedNetworkErrorMessage() { }

		[CompilerGenerated]
		public string get_Message() { }

		[CompilerGenerated]
		public WaterfallInfo get_WaterfallInfo() { }

		[CompilerGenerated]
		private void set_AdLoadFailureInfo(string value) { }

		[CompilerGenerated]
		private void set_Code(ErrorCode value) { }

		[CompilerGenerated]
		private void set_LatencyMillis(long value) { }

		[CompilerGenerated]
		private void set_MediatedNetworkErrorCode(int value) { }

		[CompilerGenerated]
		private void set_MediatedNetworkErrorMessage(string value) { }

		[CompilerGenerated]
		private void set_Message(string value) { }

		[CompilerGenerated]
		private void set_WaterfallInfo(WaterfallInfo value) { }

		public virtual string ToString() { }

	}

	internal enum InitializationStatus
	{
		NotInitialized = -4,
		DoesNotApply = -3,
		Initializing = -2,
		InitializedUnknown = -1,
		InitializedFailure = 0,
		InitializedSuccess = 1,
	}

	internal enum MaxAdLoadState
	{
		AdLoadNotAttempted = 0,
		AdLoaded = 1,
		FailedToLoad = 2,
	}

	internal class MediatedNetworkInfo
	{
		[CompilerGenerated]
		private string <Name>k__BackingField; //Field offset: 0x10
		[CompilerGenerated]
		private string <AdapterClassName>k__BackingField; //Field offset: 0x18
		[CompilerGenerated]
		private string <AdapterVersion>k__BackingField; //Field offset: 0x20
		[CompilerGenerated]
		private string <SdkVersion>k__BackingField; //Field offset: 0x28
		[CompilerGenerated]
		private InitializationStatus <InitializationStatus>k__BackingField; //Field offset: 0x30

		public private string AdapterClassName
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private string AdapterVersion
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private InitializationStatus InitializationStatus
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private string Name
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private string SdkVersion
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public MediatedNetworkInfo(IDictionary<String, Object> mediatedNetworkDictionary) { }

		[CompilerGenerated]
		public string get_AdapterClassName() { }

		[CompilerGenerated]
		public string get_AdapterVersion() { }

		[CompilerGenerated]
		public InitializationStatus get_InitializationStatus() { }

		[CompilerGenerated]
		public string get_Name() { }

		[CompilerGenerated]
		public string get_SdkVersion() { }

		private static InitializationStatus InitializationStatusFromCode(int code) { }

		[CompilerGenerated]
		private void set_AdapterClassName(string value) { }

		[CompilerGenerated]
		private void set_AdapterVersion(string value) { }

		[CompilerGenerated]
		private void set_InitializationStatus(InitializationStatus value) { }

		[CompilerGenerated]
		private void set_Name(string value) { }

		[CompilerGenerated]
		private void set_SdkVersion(string value) { }

		public virtual string ToString() { }

	}

	internal class NetworkResponseInfo
	{
		[CompilerGenerated]
		private sealed class <>c
		{
			public static readonly <>c <>9; //Field offset: 0x0
			public static Func<KeyValuePair`2<String, Object>, String> <>9__25_0; //Field offset: 0x8

			private static <>c() { }

			public <>c() { }

			internal string <ToString>b__25_0(KeyValuePair<String, Object> keyValuePair) { }

		}

		[CompilerGenerated]
		private MaxAdLoadState <AdLoadState>k__BackingField; //Field offset: 0x10
		[CompilerGenerated]
		private MediatedNetworkInfo <MediatedNetwork>k__BackingField; //Field offset: 0x18
		[CompilerGenerated]
		private Dictionary<String, Object> <Credentials>k__BackingField; //Field offset: 0x20
		[CompilerGenerated]
		private bool <IsBidding>k__BackingField; //Field offset: 0x28
		[CompilerGenerated]
		private long <LatencyMillis>k__BackingField; //Field offset: 0x30
		[CompilerGenerated]
		private ErrorInfo <Error>k__BackingField; //Field offset: 0x38

		public private MaxAdLoadState AdLoadState
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private Dictionary<String, Object> Credentials
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private ErrorInfo Error
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private bool IsBidding
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private long LatencyMillis
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private MediatedNetworkInfo MediatedNetwork
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public NetworkResponseInfo(IDictionary<String, Object> networkResponseInfoDict) { }

		[CompilerGenerated]
		public MaxAdLoadState get_AdLoadState() { }

		[CompilerGenerated]
		public Dictionary<String, Object> get_Credentials() { }

		[CompilerGenerated]
		public ErrorInfo get_Error() { }

		[CompilerGenerated]
		public bool get_IsBidding() { }

		[CompilerGenerated]
		public long get_LatencyMillis() { }

		[CompilerGenerated]
		public MediatedNetworkInfo get_MediatedNetwork() { }

		[CompilerGenerated]
		private void set_AdLoadState(MaxAdLoadState value) { }

		[CompilerGenerated]
		private void set_Credentials(Dictionary<String, Object> value) { }

		[CompilerGenerated]
		private void set_Error(ErrorInfo value) { }

		[CompilerGenerated]
		private void set_IsBidding(bool value) { }

		[CompilerGenerated]
		private void set_LatencyMillis(long value) { }

		[CompilerGenerated]
		private void set_MediatedNetwork(MediatedNetworkInfo value) { }

		public virtual string ToString() { }

	}

	internal struct Reward
	{
		public string Label; //Field offset: 0x0
		public int Amount; //Field offset: 0x8

		public bool IsValid() { }

		public virtual string ToString() { }

	}

	internal class SafeAreaInsets
	{
		[CompilerGenerated]
		private int <Left>k__BackingField; //Field offset: 0x10
		[CompilerGenerated]
		private int <Top>k__BackingField; //Field offset: 0x14
		[CompilerGenerated]
		private int <Right>k__BackingField; //Field offset: 0x18
		[CompilerGenerated]
		private int <Bottom>k__BackingField; //Field offset: 0x1C

		public private int Bottom
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private int Left
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private int Right
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private int Top
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		internal SafeAreaInsets(Int32[] insets) { }

		[CompilerGenerated]
		public int get_Bottom() { }

		[CompilerGenerated]
		public int get_Left() { }

		[CompilerGenerated]
		public int get_Right() { }

		[CompilerGenerated]
		public int get_Top() { }

		[CompilerGenerated]
		private void set_Bottom(int value) { }

		[CompilerGenerated]
		private void set_Left(int value) { }

		[CompilerGenerated]
		private void set_Right(int value) { }

		[CompilerGenerated]
		private void set_Top(int value) { }

		public virtual string ToString() { }

	}

	internal class SdkConfiguration
	{
		[CompilerGenerated]
		private bool <IsSuccessfullyInitialized>k__BackingField; //Field offset: 0x10
		[CompilerGenerated]
		private string <CountryCode>k__BackingField; //Field offset: 0x18
		[CompilerGenerated]
		private bool <IsTestModeEnabled>k__BackingField; //Field offset: 0x20
		[CompilerGenerated]
		private ConsentFlowUserGeography <ConsentFlowUserGeography>k__BackingField; //Field offset: 0x24
		[CompilerGenerated]
		private ConsentDialogState <ConsentDialogState>k__BackingField; //Field offset: 0x28

		[Obsolete("This API has been deprecated and will be removed in a future release.")]
		public private ConsentDialogState ConsentDialogState
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private ConsentFlowUserGeography ConsentFlowUserGeography
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private string CountryCode
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private bool IsSuccessfullyInitialized
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private bool IsTestModeEnabled
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public SdkConfiguration() { }

		public static SdkConfiguration Create(IDictionary<String, Object> eventProps) { }

		[CompilerGenerated]
		public ConsentDialogState get_ConsentDialogState() { }

		[CompilerGenerated]
		public ConsentFlowUserGeography get_ConsentFlowUserGeography() { }

		[CompilerGenerated]
		public string get_CountryCode() { }

		[CompilerGenerated]
		public bool get_IsSuccessfullyInitialized() { }

		[CompilerGenerated]
		public bool get_IsTestModeEnabled() { }

		[CompilerGenerated]
		private void set_ConsentDialogState(ConsentDialogState value) { }

		[CompilerGenerated]
		private void set_ConsentFlowUserGeography(ConsentFlowUserGeography value) { }

		[CompilerGenerated]
		private void set_CountryCode(string value) { }

		[CompilerGenerated]
		private void set_IsSuccessfullyInitialized(bool value) { }

		[CompilerGenerated]
		private void set_IsTestModeEnabled(bool value) { }

	}

	internal class WaterfallInfo
	{
		[CompilerGenerated]
		private sealed class <>c
		{
			public static readonly <>c <>9; //Field offset: 0x0
			public static Func<NetworkResponseInfo, String> <>9__17_0; //Field offset: 0x8

			private static <>c() { }

			public <>c() { }

			internal string <ToString>b__17_0(NetworkResponseInfo networkResponseInfo) { }

		}

		[CompilerGenerated]
		private string <Name>k__BackingField; //Field offset: 0x10
		[CompilerGenerated]
		private string <TestName>k__BackingField; //Field offset: 0x18
		[CompilerGenerated]
		private List<NetworkResponseInfo> <NetworkResponses>k__BackingField; //Field offset: 0x20
		[CompilerGenerated]
		private long <LatencyMillis>k__BackingField; //Field offset: 0x28

		public private long LatencyMillis
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private string Name
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private List<NetworkResponseInfo> NetworkResponses
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private string TestName
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public WaterfallInfo(IDictionary<String, Object> waterfallInfoDict) { }

		[CompilerGenerated]
		public long get_LatencyMillis() { }

		[CompilerGenerated]
		public string get_Name() { }

		[CompilerGenerated]
		public List<NetworkResponseInfo> get_NetworkResponses() { }

		[CompilerGenerated]
		public string get_TestName() { }

		[CompilerGenerated]
		private void set_LatencyMillis(long value) { }

		[CompilerGenerated]
		private void set_Name(string value) { }

		[CompilerGenerated]
		private void set_NetworkResponses(List<NetworkResponseInfo> value) { }

		[CompilerGenerated]
		private void set_TestName(string value) { }

		public virtual string ToString() { }

	}

	protected const string EmptyJson = "{}"; //Field offset: 0x0
	[CompilerGenerated]
	private static Nullable<Boolean> <InvokeEventsOnUnityMainThread>k__BackingField; //Field offset: 0x0
	[CompilerGenerated]
	private static bool <DisableAllLogs>k__BackingField; //Field offset: 0x2

	public static MaxCmpService CmpService
	{
		 get { } //Length: 136
	}

	internal static bool DisableAllLogs
	{
		[CompilerGenerated]
		internal get { } //Length: 72
		[CompilerGenerated]
		private set { } //Length: 80
	}

	public static Nullable<Boolean> InvokeEventsOnUnityMainThread
	{
		[CompilerGenerated]
		 get { } //Length: 72
		[CompilerGenerated]
		 set { } //Length: 76
	}

	protected MaxSdkBase() { }

	protected static string GenerateMetaData() { }

	public static MaxCmpService get_CmpService() { }

	[CompilerGenerated]
	internal static bool get_DisableAllLogs() { }

	[CompilerGenerated]
	public static Nullable<Boolean> get_InvokeEventsOnUnityMainThread() { }

	protected static Rect GetRectFromString(string rectPropString) { }

	protected static void HandleBackgroundCallback(string propsStr) { }

	protected static void HandleExtraParameter(string key, string value) { }

	protected static void InitializeEventExecutor() { }

	protected static string SerializeLocalExtraParameterValue(object value) { }

	[CompilerGenerated]
	private static void set_DisableAllLogs(bool value) { }

	[CompilerGenerated]
	public static void set_InvokeEventsOnUnityMainThread(Nullable<Boolean> value) { }

	protected static void ValidateAdUnitIdentifier(string adUnitIdentifier, string debugPurpose) { }

}


//Type is in global namespace

public class WebRequest : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action<Boolean> <>9__20_0; //Field offset: 0x8
		public static Action<Boolean> <>9__26_0; //Field offset: 0x10

		private static <>c() { }

		public <>c() { }

		internal void <RequestTime>b__26_0(bool _callback) { }

		internal void <Start>b__20_0(bool _callback) { }

	}

	[CompilerGenerated]
	private sealed class <AbortWWW>d__37 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public WebRequest <>4__this; //Field offset: 0x20
		public UnityWebRequest w; //Field offset: 0x28
		public Action<Boolean> _callback; //Field offset: 0x30

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <AbortWWW>d__37(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private sealed class <CheckInternet>d__46 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public Action<Boolean> connectionStatus; //Field offset: 0x20
		public WebRequest <>4__this; //Field offset: 0x28
		public bool checkAndGetToken; //Field offset: 0x30
		private bool <connectivityResult>5__2; //Field offset: 0x31
		private UnityWebRequest <request>5__3; //Field offset: 0x38

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <CheckInternet>d__46(int <>1__state) { }

		private void <>m__Finally1() { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private sealed class <CheckInternetConnectivity>d__47 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public WebRequest <>4__this; //Field offset: 0x20
		public Action<Boolean> action; //Field offset: 0x28
		private WWW <www>5__2; //Field offset: 0x30
		private float <timer>5__3; //Field offset: 0x38
		private bool <failed>5__4; //Field offset: 0x3C

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <CheckInternetConnectivity>d__47(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private sealed class <Checkqueue>d__21 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public WebRequest <>4__this; //Field offset: 0x20

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <Checkqueue>d__21(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private sealed class <Get>d__43 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public WebRequest <>4__this; //Field offset: 0x20
		public string url; //Field offset: 0x28
		public string header; //Field offset: 0x30
		public int timeout; //Field offset: 0x38
		public Action<String> callback; //Field offset: 0x40
		private string <result>5__2; //Field offset: 0x48
		private UnityWebRequest <www>5__3; //Field offset: 0x50

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <Get>d__43(int <>1__state) { }

		private void <>m__Finally1() { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private sealed class <GetNTPTime>d__35 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public WebRequest <>4__this; //Field offset: 0x20
		public Action<Boolean> _callback; //Field offset: 0x28

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <GetNTPTime>d__35(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private sealed class <GetText>d__34 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public WebRequest <>4__this; //Field offset: 0x20
		public Action<Boolean> _callback; //Field offset: 0x28

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <GetText>d__34(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private sealed class <HandleQueueLastItem>d__38 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		private UnityWebRequest <www>5__2; //Field offset: 0x20
		private float <t>5__3; //Field offset: 0x28
		private RequestData <myResData>5__4; //Field offset: 0x30

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <HandleQueueLastItem>d__38(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	[CompilerGenerated]
	private sealed class <Post>d__41 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public WebRequest <>4__this; //Field offset: 0x20
		public string url; //Field offset: 0x28
		public string dataJson; //Field offset: 0x30
		public int timeout; //Field offset: 0x38
		public Action<Dictionary`2<Int32, String>> callBack; //Field offset: 0x40
		private Dictionary<Int32, String> <result>5__2; //Field offset: 0x48
		private UnityWebRequest <www>5__3; //Field offset: 0x50

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 8
		}

		[DebuggerHidden]
		public <Post>d__41(int <>1__state) { }

		private override bool MoveNext() { }

		[DebuggerHidden]
		private override object System.Collections.Generic.IEnumerator<System.Object>.get_Current() { }

		[DebuggerHidden]
		private override object System.Collections.IEnumerator.get_Current() { }

		[DebuggerHidden]
		private override void System.Collections.IEnumerator.Reset() { }

		[DebuggerHidden]
		private override void System.IDisposable.Dispose() { }

	}

	public static bool timeEvent; //Field offset: 0x0
	private const string TimeApiUrl = "https://script.googleusercontent.com/macros/echo?user_content_key=wyVufAjy3kTem9hmziAyxsIQLl5tsvThOLIoMEVwNH-0KeJI7NjWPMleKPrpBKqAq1_Rd2xPsPNBYGYFdhVfC4hEK1xG0KDkm5_BxDlH2jW0nuo2oDemN9CCS2h10ox_1xSncGQajx_ryfhECjZEnF7jsIR_0x8AUlSAHyrbdnDKwhFC1o46HYOaat37MPTV863mat2F1Yxw2H4-ioxSXY8Ub664x9AGDmk-Dc0_oOyXHb92jR6-ig&lib=MrocjxHo_y8ejrGkae9DeYTvNq89D09OR"; //Field offset: 0x0
	private const double ConnectivityCheckInterval = 2; //Field offset: 0x0
	public static DateTime utcTime; //Field offset: 0x8
	public static string baseUrl; //Field offset: 0x10
	public static string assetBundleBaseUrl; //Field offset: 0x18
	public static string updateService; //Field offset: 0x20
	public static WebRequest ins; //Field offset: 0x28
	private static bool _lastInternetConnectivityCheckResult; //Field offset: 0x30
	private static double _lastInternetConnectivityCheckTime; //Field offset: 0x38
	public bool isRequestInProcess; //Field offset: 0x20
	private bool timeOut; //Field offset: 0x21
	private float startConnection; //Field offset: 0x24
	public float connectionTime; //Field offset: 0x28
	public bool timerStatus; //Field offset: 0x2C
	public string connectionCheckUrl; //Field offset: 0x30
	public int connectionCheckTimeout; //Field offset: 0x38
	public bool isInEvent; //Field offset: 0x3C
	public DateTime Date; //Field offset: 0x40
	private bool gotTime; //Field offset: 0x48
	private float lastSytemUptime; //Field offset: 0x4C
	private float updateTime; //Field offset: 0x50
	private int CallB; //Field offset: 0x54
	private bool abortedAlready; //Field offset: 0x58

	public int callB
	{
		 get { } //Length: 8
		 set { } //Length: 8
	}

	public DateTime currentDate
	{
		 get { } //Length: 124
	}

	public bool _CheckInternetConnectivity() { }

	private static WebRequest() { }

	public WebRequest() { }

	[CompilerGenerated]
	private void <CheckInternetThenSetToken>b__45_0(bool callback) { }

	[CompilerGenerated]
	private void <TimeOut>b__48_0(bool isConnected) { }

	[IteratorStateMachine(typeof(<AbortWWW>d__37))]
	private IEnumerator AbortWWW(UnityWebRequest w, Action<Boolean> _callback) { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<CheckInternet>d__46))]
	public IEnumerator CheckInternet(Action<Boolean> connectionStatus, bool checkAndGetToken = false) { }

	[IteratorStateMachine(typeof(<CheckInternetConnectivity>d__47))]
	public IEnumerator CheckInternetConnectivity(Action<Boolean> action) { }

	public void CheckInternetThenSetToken() { }

	[IteratorStateMachine(typeof(<Checkqueue>d__21))]
	private IEnumerator Checkqueue() { }

	[IteratorStateMachine(typeof(<Get>d__43))]
	public IEnumerator Get(string url, string header, Action<String> callback, int timeout = 5) { }

	public void Get(string url, Dictionary<String, String> customHeaders, Action<Dictionary`2<Int32, String>> callback, int timeout = 5) { }

	public int get_callB() { }

	public DateTime get_currentDate() { }

	[IteratorStateMachine(typeof(<GetNTPTime>d__35))]
	private IEnumerator GetNTPTime(Action<Boolean> _callback) { }

	private float GetSystemUptime() { }

	[IteratorStateMachine(typeof(<GetText>d__34))]
	public IEnumerator GetText(Action<Boolean> _callback, bool bypass = false) { }

	public bool GetTimeOutState() { }

	[IteratorStateMachine(typeof(<HandleQueueLastItem>d__38))]
	private IEnumerator HandleQueueLastItem() { }

	private void IsInEvent() { }

	[IteratorStateMachine(typeof(<Post>d__41))]
	public IEnumerator Post(string url, string dataJson, Action<Dictionary`2<Int32, String>> callBack, int timeout = 5) { }

	public void Post(string url, Dictionary<String, String> postFields, Dictionary<String, String> customHeaders, Action<Dictionary`2<Int32, String>> callBack, int timeout = 5) { }

	private void RequestTime() { }

	public void set_callB(int value) { }

	public void SetTimeOutFlag(bool flag) { }

	private void Start() { }

	public bool StartConnectionFailed() { }

	public void TimeOut() { }

}


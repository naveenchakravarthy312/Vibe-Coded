namespace Utility;

public class NTPDate : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <WaitForRequest>d__37 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public NTPDate <>4__this; //Field offset: 0x20
		private float <startWaitTime>5__2; //Field offset: 0x28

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
		public <WaitForRequest>d__37(int <>1__state) { }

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

	internal sealed class TimeInitialized : MulticastDelegate
	{

		public TimeInitialized(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke() { }

	}

	internal sealed class TimeRequestError : MulticastDelegate
	{

		public TimeRequestError(object object, IntPtr method) { }

		public override IAsyncResult BeginInvoke(AsyncCallback callback, object object) { }

		public override void EndInvoke(IAsyncResult result) { }

		public override void Invoke() { }

	}

	public static NTPDate Instance; //Field offset: 0x0
	private const string NTP_SERVER0 = "pool.ntp.org"; //Field offset: 0x0
	private const string NTP_SERVER1 = "1.uk.pool.ntp.org"; //Field offset: 0x0
	private const string NTP_SERVER2 = "2.uk.pool.ntp.org"; //Field offset: 0x0
	private const string NTP_SERVER3 = "3.uk.pool.ntp.org"; //Field offset: 0x0
	private const int NTP_SERVER_PORT = 123; //Field offset: 0x0
	private const int NTP_BUFFER_SIZE = 48; //Field offset: 0x0
	private const int NTP_HEADER = 35; //Field offset: 0x0
	private const float NTP_TIMEOUT = 3; //Field offset: 0x0
	public bool gotTime; //Field offset: 0x20
	[CompilerGenerated]
	private TimeInitialized OnTimeInitialized; //Field offset: 0x28
	[CompilerGenerated]
	private TimeRequestError OnTimeRequestError; //Field offset: 0x30
	private bool isTimeInitialized; //Field offset: 0x38
	private DateTime ntpDate; //Field offset: 0x40
	private float updateTime; //Field offset: 0x48
	private float lastSytemUptime; //Field offset: 0x4C
	private UdpClient udpClient; //Field offset: 0x50
	private Thread timeRequestThread; //Field offset: 0x58
	private bool threadRunning; //Field offset: 0x60
	private Byte[] recivedTimeData; //Field offset: 0x68
	public bool processing; //Field offset: 0x70
	public bool fromServer; //Field offset: 0x71

	public event TimeInitialized OnTimeInitialized
	{
		[CompilerGenerated]
		 add { } //Length: 156
		[CompilerGenerated]
		 remove { } //Length: 156
	}

	public event TimeRequestError OnTimeRequestError
	{
		[CompilerGenerated]
		 add { } //Length: 156
		[CompilerGenerated]
		 remove { } //Length: 156
	}

	public DateTime Date
	{
		 get { } //Length: 124
	}

	public private bool IsTimeInitialized
	{
		 get { } //Length: 8
		private set { } //Length: 52
	}

	public NTPDate() { }

	[CompilerGenerated]
	public void add_OnTimeInitialized(TimeInitialized value) { }

	[CompilerGenerated]
	public void add_OnTimeRequestError(TimeRequestError value) { }

	private void Awake() { }

	public void Dispose() { }

	public DateTime get_Date() { }

	public bool get_IsTimeInitialized() { }

	private float GetSystemUptime() { }

	private void OnApplicationPause(bool isPaused) { }

	private void OnApplicationQuit() { }

	public void RefreshNetworkTimeAsync() { }

	[CompilerGenerated]
	public void remove_OnTimeInitialized(TimeInitialized value) { }

	[CompilerGenerated]
	public void remove_OnTimeRequestError(TimeRequestError value) { }

	private void Request() { }

	public void Reset() { }

	private void set_IsTimeInitialized(bool value) { }

	public void SetTime(DateTime time) { }

	[IteratorStateMachine(typeof(<WaitForRequest>d__37))]
	private IEnumerator WaitForRequest() { }

}


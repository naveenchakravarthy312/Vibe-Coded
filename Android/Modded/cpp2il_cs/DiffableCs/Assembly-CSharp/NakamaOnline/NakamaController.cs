namespace NakamaOnline;

public class NakamaController : MonoBehaviour
{
	[CompilerGenerated]
	private struct <ConnectDevice>d__10 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncTaskMethodBuilder <>t__builder; //Field offset: 0x8
		public NakamaController <>4__this; //Field offset: 0x20
		private TaskAwaiter<Boolean> <>u__1; //Field offset: 0x28

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private struct <Initialize>d__12 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncTaskMethodBuilder<Boolean> <>t__builder; //Field offset: 0x8
		public NakamaController <>4__this; //Field offset: 0x20
		public string deviceId; //Field offset: 0x28
		private RetryConfiguration <retryConfiguration>5__2; //Field offset: 0x30
		private Client <client>5__3; //Field offset: 0x38
		private ISocket <socket>5__4; //Field offset: 0x40
		private ISession <session>5__5; //Field offset: 0x48
		private object <>7__wrap5; //Field offset: 0x50
		private int <>7__wrap6; //Field offset: 0x58
		private TaskAwaiter<ISession> <>u__1; //Field offset: 0x60
		private TaskAwaiter <>u__2; //Field offset: 0x68
		private TaskAwaiter<IApiAccount> <>u__3; //Field offset: 0x70

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private struct <ListLeaderboardRecordsAsync>d__15 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncTaskMethodBuilder<IApiLeaderboardRecordList> <>t__builder; //Field offset: 0x8
		public NakamaController <>4__this; //Field offset: 0x20
		public int limit; //Field offset: 0x28
		private IApiLeaderboardRecordList <result>5__2; //Field offset: 0x30
		private CancellationTokenSource <cts>5__3; //Field offset: 0x38
		private TaskAwaiter<IApiLeaderboardRecordList> <>u__1; //Field offset: 0x40

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private struct <ListLeaderboardRecordsAsyncOwner>d__14 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncTaskMethodBuilder<IApiLeaderboardRecordList> <>t__builder; //Field offset: 0x8
		public NakamaController <>4__this; //Field offset: 0x20
		public int limit; //Field offset: 0x28
		private IApiLeaderboardRecordList <result>5__2; //Field offset: 0x30
		private CancellationTokenSource <cts>5__3; //Field offset: 0x38
		private TaskAwaiter<IApiLeaderboardRecordList> <>u__1; //Field offset: 0x40

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	[CompilerGenerated]
	private struct <WriteLeaderboardRecordAsync>d__13 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncTaskMethodBuilder<IApiLeaderboardRecord> <>t__builder; //Field offset: 0x8
		public NakamaController <>4__this; //Field offset: 0x20
		public bool writeInCache; //Field offset: 0x28
		private IApiLeaderboardRecord <ourResult>5__2; //Field offset: 0x30
		private CancellationTokenSource <cts>5__3; //Field offset: 0x38
		private TaskAwaiter<IApiLeaderboardRecord> <>u__1; //Field offset: 0x40

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	public static OnlinePhase OnPhase; //Field offset: 0x0
	public static bool nakaConnected; //Field offset: 0x4
	[SerializeField]
	private GameConnection _connection; //Field offset: 0x20
	[SerializeField]
	private ServerInfo _serverInfo; //Field offset: 0x28
	private IApiLeaderboardRecord cachedOurResult; //Field offset: 0x30
	private IApiLeaderboardRecordList cachedListResult; //Field offset: 0x38
	private bool cachedLeaderboard; //Field offset: 0x40
	private DateTime refreshedTime; //Field offset: 0x48
	private int timeout; //Field offset: 0x50

	public NakamaController() { }

	[AsyncStateMachine(typeof(<ConnectDevice>d__10))]
	public Task ConnectDevice() { }

	private string GetDeviceId() { }

	[AsyncStateMachine(typeof(<Initialize>d__12))]
	private Task<Boolean> Initialize(string deviceId) { }

	[AsyncStateMachine(typeof(<ListLeaderboardRecordsAsync>d__15))]
	public Task<IApiLeaderboardRecordList> ListLeaderboardRecordsAsync(int limit) { }

	[AsyncStateMachine(typeof(<ListLeaderboardRecordsAsyncOwner>d__14))]
	public Task<IApiLeaderboardRecordList> ListLeaderboardRecordsAsyncOwner(int limit) { }

	private void Start() { }

	[AsyncStateMachine(typeof(<WriteLeaderboardRecordAsync>d__13))]
	public Task<IApiLeaderboardRecord> WriteLeaderboardRecordAsync(bool writeInCache = true) { }

}


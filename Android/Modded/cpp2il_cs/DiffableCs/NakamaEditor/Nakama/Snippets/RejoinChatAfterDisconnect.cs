namespace Nakama.Snippets;

public class RejoinChatAfterDisconnect : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action <>9__3_0; //Field offset: 0x8
		public static Action<IApiChannelMessage> <>9__3_3; //Field offset: 0x10

		private static <>c() { }

		public <>c() { }

		internal void <Start>b__3_0() { }

		internal void <Start>b__3_3(IApiChannelMessage message) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass3_0
	{
		public List<IUserPresence> roomUsers; //Field offset: 0x10

		public <>c__DisplayClass3_0() { }

		internal void <Start>b__1() { }

		internal void <Start>b__2(IChannelPresenceEvent presenceEvent) { }

	}

	[CompilerGenerated]
	private struct <Start>d__3 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
		public RejoinChatAfterDisconnect <>4__this; //Field offset: 0x28
		private <>c__DisplayClass3_0 <>8__1; //Field offset: 0x30
		private ISession <session>5__2; //Field offset: 0x38
		private TaskAwaiter<ISession> <>u__1; //Field offset: 0x40
		private TaskAwaiter <>u__2; //Field offset: 0x48
		private TaskAwaiter<IChannel> <>u__3; //Field offset: 0x50

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	private const string RoomName = "heroes"; //Field offset: 0x0
	private readonly IClient _client; //Field offset: 0x20
	private ISocket _socket; //Field offset: 0x28

	public RejoinChatAfterDisconnect() { }

	private void OnApplicationQuit() { }

	[AsyncStateMachine(typeof(<Start>d__3))]
	private void Start() { }

}


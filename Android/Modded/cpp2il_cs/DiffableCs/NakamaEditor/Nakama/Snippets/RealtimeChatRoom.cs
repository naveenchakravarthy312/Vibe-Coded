namespace Nakama.Snippets;

public class RealtimeChatRoom : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action <>9__3_0; //Field offset: 0x8
		public static Action <>9__3_1; //Field offset: 0x10
		public static Comparison<IApiChannelMessage> <>9__5_0; //Field offset: 0x18

		private static <>c() { }

		public <>c() { }

		internal int <AddListSorted>b__5_0(IApiChannelMessage a, IApiChannelMessage b) { }

		internal void <Start>b__3_0() { }

		internal void <Start>b__3_1() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass3_0
	{
		public List<IUserPresence> roomUsers; //Field offset: 0x10
		public List<IApiChannelMessage> messageList; //Field offset: 0x18

		public <>c__DisplayClass3_0() { }

		internal void <Start>b__2(IChannelPresenceEvent presenceEvent) { }

		internal void <Start>b__3(IApiChannelMessage message) { }

	}

	[CompilerGenerated]
	private struct <Start>d__3 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
		public RealtimeChatRoom <>4__this; //Field offset: 0x28
		private <>c__DisplayClass3_0 <>8__1; //Field offset: 0x30
		private TaskAwaiter<ISession> <>u__1; //Field offset: 0x38
		private TaskAwaiter <>u__2; //Field offset: 0x40
		private TaskAwaiter<IChannel> <>u__3; //Field offset: 0x48

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	private const string RoomName = "heroes"; //Field offset: 0x0
	private IClient _client; //Field offset: 0x20
	private ISocket _socket; //Field offset: 0x28

	public RealtimeChatRoom() { }

	private static void AddListSorted(List<IApiChannelMessage> messageList, IApiChannelMessage message) { }

	private void OnApplicationQuit() { }

	[AsyncStateMachine(typeof(<Start>d__3))]
	private void Start() { }

}


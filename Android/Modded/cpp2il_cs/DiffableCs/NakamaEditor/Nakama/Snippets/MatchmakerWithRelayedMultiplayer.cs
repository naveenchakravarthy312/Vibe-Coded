namespace Nakama.Snippets;

public class MatchmakerWithRelayedMultiplayer : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action <>9__2_0; //Field offset: 0x8
		public static Action <>9__2_1; //Field offset: 0x10

		private static <>c() { }

		public <>c() { }

		internal void <Start>b__2_0() { }

		internal void <Start>b__2_1() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass2_0
	{
		private struct <<Start>b__2>d : IAsyncStateMachine
		{
			public int <>1__state; //Field offset: 0x0
			public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
			public IMatchmakerMatched matched; //Field offset: 0x28
			public <>c__DisplayClass2_0 <>4__this; //Field offset: 0x30
			private TaskAwaiter<IMatch> <>u__1; //Field offset: 0x38

			private override void MoveNext() { }

			[DebuggerHidden]
			private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

		}

		private struct <<Start>b__4>d : IAsyncStateMachine
		{
			public int <>1__state; //Field offset: 0x0
			public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
			public <>c__DisplayClass2_0 <>4__this; //Field offset: 0x28
			public IMatchmakerMatched matched; //Field offset: 0x30
			private TaskAwaiter<IMatch> <>u__1; //Field offset: 0x38

			private override void MoveNext() { }

			[DebuggerHidden]
			private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

		}

		public MatchmakerWithRelayedMultiplayer <>4__this; //Field offset: 0x10
		public IUserPresence self; //Field offset: 0x18
		public List<IUserPresence> connectedOpponents; //Field offset: 0x20
		public ISocket socket2; //Field offset: 0x28

		public <>c__DisplayClass2_0() { }

		[AsyncStateMachine(typeof(<<Start>b__2>d))]
		internal void <Start>b__2(IMatchmakerMatched matched) { }

		internal void <Start>b__3(IMatchPresenceEvent presenceEvent) { }

		[AsyncStateMachine(typeof(<<Start>b__4>d))]
		internal void <Start>b__4(IMatchmakerMatched matched) { }

	}

	[CompilerGenerated]
	private struct <Start>d__2 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
		public MatchmakerWithRelayedMultiplayer <>4__this; //Field offset: 0x28
		private <>c__DisplayClass2_0 <>8__1; //Field offset: 0x30
		private TaskAwaiter<ISession> <>u__1; //Field offset: 0x38
		private TaskAwaiter <>u__2; //Field offset: 0x40
		private TaskAwaiter<IMatchmakerTicket> <>u__3; //Field offset: 0x48

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	private readonly IClient _client; //Field offset: 0x20
	private ISocket _socket; //Field offset: 0x28

	public MatchmakerWithRelayedMultiplayer() { }

	private void OnApplicationQuit() { }

	[AsyncStateMachine(typeof(<Start>d__2))]
	private void Start() { }

}


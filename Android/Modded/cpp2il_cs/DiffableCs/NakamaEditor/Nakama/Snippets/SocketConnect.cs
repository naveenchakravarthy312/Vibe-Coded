namespace Nakama.Snippets;

public class SocketConnect : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action <>9__2_0; //Field offset: 0x8
		public static Action <>9__2_1; //Field offset: 0x10
		public static Action<Exception> <>9__2_2; //Field offset: 0x18

		private static <>c() { }

		public <>c() { }

		internal void <Awake>b__2_0() { }

		internal void <Awake>b__2_1() { }

		internal void <Awake>b__2_2(Exception e) { }

	}

	[CompilerGenerated]
	private struct <Awake>d__2 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
		public SocketConnect <>4__this; //Field offset: 0x28
		private TaskAwaiter<ISession> <>u__1; //Field offset: 0x30
		private TaskAwaiter <>u__2; //Field offset: 0x38

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	private readonly IClient _client; //Field offset: 0x20
	private ISocket _socket; //Field offset: 0x28

	public SocketConnect() { }

	[AsyncStateMachine(typeof(<Awake>d__2))]
	private void Awake() { }

	private void OnApplicationQuit() { }

}


namespace Nakama.Snippets;

public class WebGLConnect : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action <>9__6_0; //Field offset: 0x8
		public static Action <>9__6_1; //Field offset: 0x10
		public static Action<Exception> <>9__6_2; //Field offset: 0x18

		private static <>c() { }

		public <>c() { }

		internal void <Awake>b__6_0() { }

		internal void <Awake>b__6_1() { }

		internal void <Awake>b__6_2(Exception e) { }

	}

	[CompilerGenerated]
	private struct <Awake>d__6 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
		public WebGLConnect <>4__this; //Field offset: 0x28
		private string <udid>5__2; //Field offset: 0x30
		private TaskAwaiter<ISession> <>u__1; //Field offset: 0x38
		private TaskAwaiter <>u__2; //Field offset: 0x40
		private TaskAwaiter<IMatch> <>u__3; //Field offset: 0x48

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	private const string SessionTokenKey = "nksession"; //Field offset: 0x0
	private const string UdidKey = "udid"; //Field offset: 0x0
	private IClient _client; //Field offset: 0x20
	private ISocket _socket; //Field offset: 0x28
	public string serverText; //Field offset: 0x30
	public string serverPortText; //Field offset: 0x38

	public WebGLConnect() { }

	[AsyncStateMachine(typeof(<Awake>d__6))]
	public void Awake() { }

	private void OnApplicationQuit() { }

}


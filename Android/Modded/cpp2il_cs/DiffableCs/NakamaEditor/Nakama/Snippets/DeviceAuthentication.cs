namespace Nakama.Snippets;

public class DeviceAuthentication : MonoBehaviour
{
	[CompilerGenerated]
	private struct <Awake>d__3 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
		public DeviceAuthentication <>4__this; //Field offset: 0x28
		private string <deviceId>5__2; //Field offset: 0x30
		private TaskAwaiter<ISession> <>u__1; //Field offset: 0x38

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	private const string SessionTokenKey = "nksession"; //Field offset: 0x0
	private const string UdidKey = "udid"; //Field offset: 0x0
	private readonly IClient _client; //Field offset: 0x20

	public DeviceAuthentication() { }

	[AsyncStateMachine(typeof(<Awake>d__3))]
	private void Awake() { }

}


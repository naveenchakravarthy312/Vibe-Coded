namespace Nakama.Snippets;

public class AccountAndUsers : MonoBehaviour
{
	[CompilerGenerated]
	private struct <Awake>d__1 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
		public AccountAndUsers <>4__this; //Field offset: 0x28
		private ISession <session>5__2; //Field offset: 0x30
		private TaskAwaiter<ISession> <>u__1; //Field offset: 0x38
		private TaskAwaiter<IApiAccount> <>u__2; //Field offset: 0x40
		private TaskAwaiter<IApiUsers> <>u__3; //Field offset: 0x48

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}

	private readonly IClient _client; //Field offset: 0x20

	public AccountAndUsers() { }

	[AsyncStateMachine(typeof(<Awake>d__1))]
	private void Awake() { }

}


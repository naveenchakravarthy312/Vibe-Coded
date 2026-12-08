namespace Nakama.Snippets;

public class NakamaManagerUsage : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action <>9__0_0; //Field offset: 0x8
		public static Action <>9__0_1; //Field offset: 0x10

		private static <>c() { }

		public <>c() { }

		internal void <Start>b__0_0() { }

		internal void <Start>b__0_1() { }

	}

	[CompilerGenerated]
	private struct <Start>d__0 : IAsyncStateMachine
	{
		public int <>1__state; //Field offset: 0x0
		public AsyncVoidMethodBuilder <>t__builder; //Field offset: 0x8
		private ISession <session>5__2; //Field offset: 0x28
		private TaskAwaiter<ISession> <>u__1; //Field offset: 0x30
		private TaskAwaiter<IApiAccount> <>u__2; //Field offset: 0x38
		private TaskAwaiter <>u__3; //Field offset: 0x40

		private override void MoveNext() { }

		[DebuggerHidden]
		private override void SetStateMachine(IAsyncStateMachine stateMachine) { }

	}


	public NakamaManagerUsage() { }

	[AsyncStateMachine(typeof(<Start>d__0))]
	private void Start() { }

}


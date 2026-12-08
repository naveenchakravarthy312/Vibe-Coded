//Type is in global namespace

public class GameCenterServiceManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action<Boolean> <>9__15_1; //Field offset: 0x8

		private static <>c() { }

		public <>c() { }

		internal void <SignOut>b__15_1(bool callback) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass12_0
	{
		public FirebaseAuth auth; //Field offset: 0x10
		public GameCenterServiceManager <>4__this; //Field offset: 0x18

		public <>c__DisplayClass12_0() { }

		internal void <SignInCallback>b__3(Task<Credential> task) { }

	}

	[CompilerGenerated]
	private sealed class <CheckingLogin>d__17 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public GameCenterServiceManager <>4__this; //Field offset: 0x20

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
		public <CheckingLogin>d__17(int <>1__state) { }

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

	[CompilerGenerated]
	private sealed class <SignOutForTimeOut>d__10 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public GameCenterServiceManager <>4__this; //Field offset: 0x20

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
		public <SignOutForTimeOut>d__10(int <>1__state) { }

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

	public static GameCenterServiceManager ins; //Field offset: 0x0
	public string GameCenterService; //Field offset: 0x20
	private int isFirst; //Field offset: 0x28
	private string tokenId; //Field offset: 0x30
	private string email; //Field offset: 0x38
	private int state; //Field offset: 0x40
	private bool isOnAppLoad; //Field offset: 0x44
	private bool loginDone; //Field offset: 0x45

	public GameCenterServiceManager() { }

	[CompilerGenerated]
	private void <CheckingLogin>b__17_0(bool result) { }

	[CompilerGenerated]
	private void <SignInCallback>b__12_0(Task<Credential> task) { }

	[CompilerGenerated]
	private void <SignInCallback>b__12_1(Task<FirebaseUser> task) { }

	[CompilerGenerated]
	private void <SignInCallback>b__12_2(bool _callback) { }

	[CompilerGenerated]
	private void <SignInCallback>b__12_4(Task<FirebaseUser> task) { }

	[CompilerGenerated]
	private void <SignOut>b__15_0(bool _callback) { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<CheckingLogin>d__17))]
	private IEnumerator CheckingLogin(bool signIn) { }

	public void ClearAccuntData() { }

	public bool GetConnectionState() { }

	public string GetEmailAddress() { }

	public string GetGamerUsername() { }

	public string GetTokenId() { }

	public bool IsOnAppLoad() { }

	public void OnConnectClick() { }

	public void SetIsOnAppLoad(bool appload) { }

	private void SignInCallback(bool callResult) { }

	public void SignOut() { }

	public void SignOutForLoadFailed(bool silence = false) { }

	[IteratorStateMachine(typeof(<SignOutForTimeOut>d__10))]
	private IEnumerator SignOutForTimeOut() { }

}


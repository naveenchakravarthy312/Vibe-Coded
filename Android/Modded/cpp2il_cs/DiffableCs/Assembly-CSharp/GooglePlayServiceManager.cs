//Type is in global namespace

public class GooglePlayServiceManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action<Boolean> <>9__16_0; //Field offset: 0x8
		public static Action<Boolean> <>9__18_0; //Field offset: 0x10
		public static Action<Boolean> <>9__21_0; //Field offset: 0x18
		public static Action<Boolean> <>9__22_0; //Field offset: 0x20
		public static Action<Boolean> <>9__26_0; //Field offset: 0x28

		private static <>c() { }

		public <>c() { }

		internal void <AddPointToLeaderboard>b__21_0(bool success) { }

		internal void <AddPointToLeaderboard>b__22_0(bool success) { }

		internal void <IncrementalAchievement>b__18_0(bool success) { }

		internal void <SignOut>b__26_0(bool _callback) { }

		internal void <UnlockAchievement>b__16_0(bool success) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass12_0
	{
		public GooglePlayServiceManager <>4__this; //Field offset: 0x10
		public bool signIn; //Field offset: 0x18
		public Action<Boolean> <>9__3; //Field offset: 0x20
		public Action<Task`1<FirebaseUser>> <>9__2; //Field offset: 0x28

		public <>c__DisplayClass12_0() { }

		internal void <OnConnectClick>b__2(Task<FirebaseUser> task) { }

		internal void <OnConnectClick>b__3(bool _callback) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass12_1
	{
		public CancellationTokenSource cancellationTokenSource; //Field offset: 0x10
		public <>c__DisplayClass12_0 CS$<>8__locals1; //Field offset: 0x18

		public <>c__DisplayClass12_1() { }

		internal void <OnConnectClick>b__0(bool result) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass12_2
	{
		public FirebaseAuth auth; //Field offset: 0x10
		public <>c__DisplayClass12_1 CS$<>8__locals2; //Field offset: 0x18

		public <>c__DisplayClass12_2() { }

		internal void <OnConnectClick>b__1(string authcode) { }

	}

	[CompilerGenerated]
	private sealed class <CheckingLogin>d__29 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public GooglePlayServiceManager <>4__this; //Field offset: 0x20
		public bool signIn; //Field offset: 0x28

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
		public <CheckingLogin>d__29(int <>1__state) { }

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
	private sealed class <SignOutForTimeOut>d__11 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public GooglePlayServiceManager <>4__this; //Field offset: 0x20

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
		public <SignOutForTimeOut>d__11(int <>1__state) { }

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

	public static GooglePlayServiceManager ins; //Field offset: 0x0
	public string playService; //Field offset: 0x20
	public string webClientId; //Field offset: 0x28
	private int isFirst; //Field offset: 0x30
	private string tokenId; //Field offset: 0x38
	private string email; //Field offset: 0x40
	private int state; //Field offset: 0x48
	private string googleAuthtoken; //Field offset: 0x50
	private bool loginDone; //Field offset: 0x58

	public GooglePlayServiceManager() { }

	[CompilerGenerated]
	private void <CheckingLogin>b__29_0(bool result) { }

	public void AchievementIncrementalAddByGloryQuestItem(int quest, int _progress, int _requireQuantity) { }

	public void AchievementIncrementalAddByQuantity(int _requireQuantity, int _carRequireIndex, int _progress) { }

	public void AchivementLevelUpCall(int level) { }

	public void AddPointToLeaderboard() { }

	public void AddPointToLeaderboard(double point) { }

	private void Awake() { }

	public void CaptureVideo() { }

	[IteratorStateMachine(typeof(<CheckingLogin>d__29))]
	private IEnumerator CheckingLogin(bool signIn) { }

	public void ClearAccuntData() { }

	public bool GetConnectionState() { }

	public string GetEmailAddress() { }

	public string GetGamerUsername() { }

	public string GetTokenId() { }

	public void IncrementalAchievement(string achivementID, int step) { }

	public void OnConnectClick(bool signIn) { }

	public void ShowAchieve() { }

	public void ShowLeaderboard() { }

	public void ShowSpecificLeaderboard() { }

	public void SignOut() { }

	public void SignOutForLoadFailed(bool silence = false) { }

	[IteratorStateMachine(typeof(<SignOutForTimeOut>d__11))]
	private IEnumerator SignOutForTimeOut() { }

	public void UnlockAchievement(string achievementID, double prosses) { }

}


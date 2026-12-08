//Type is in global namespace

public class SplashManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <GetNotificationReward>d__11 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public int count; //Field offset: 0x20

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
		public <GetNotificationReward>d__11(int <>1__state) { }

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
	private sealed class <LoadAsyncScene>d__9 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public SplashManager <>4__this; //Field offset: 0x20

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
		public <LoadAsyncScene>d__9(int <>1__state) { }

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
	private sealed class <LoadingGame>d__10 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public SplashManager <>4__this; //Field offset: 0x20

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
		public <LoadingGame>d__10(int <>1__state) { }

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

	public static SplashManager ins; //Field offset: 0x0
	public bool isExternal; //Field offset: 0x20
	private bool splashLoadingFinished; //Field offset: 0x21
	private bool complateRequest; //Field offset: 0x22
	private bool iapTimeOut; //Field offset: 0x23
	public Slider loadSlider; //Field offset: 0x28
	public GameObject splashScreenPage; //Field offset: 0x30

	public SplashManager() { }

	[CompilerGenerated]
	private void <LoadingGame>b__10_0(int callback) { }

	[CompilerGenerated]
	private void <LoadingGame>b__10_1(int callback) { }

	[CompilerGenerated]
	private void <Start>b__8_0(bool isConnect) { }

	private void Awake() { }

	public void DeactiveSplashScreen() { }

	[IteratorStateMachine(typeof(<GetNotificationReward>d__11))]
	private IEnumerator GetNotificationReward(int count) { }

	public bool IsLoadingFinished() { }

	[IteratorStateMachine(typeof(<LoadAsyncScene>d__9))]
	private IEnumerator LoadAsyncScene() { }

	[IteratorStateMachine(typeof(<LoadingGame>d__10))]
	private IEnumerator LoadingGame() { }

	private void OnDisable() { }

	public void SetIapState(bool state) { }

	public void SetRequestFlag(bool flag) { }

	private void Start() { }

}


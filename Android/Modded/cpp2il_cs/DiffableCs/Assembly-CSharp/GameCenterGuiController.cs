//Type is in global namespace

public class GameCenterGuiController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action<Boolean> <>9__7_1; //Field offset: 0x8

		private static <>c() { }

		public <>c() { }

		internal void <SignButtonCoroutine>b__7_1(bool _callback) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass7_0
	{
		public bool internetConnection; //Field offset: 0x10

		public <>c__DisplayClass7_0() { }

		internal void <SignButtonCoroutine>b__0(bool connection) { }

	}

	[CompilerGenerated]
	private sealed class <SignButtonCoroutine>d__7 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		private <>c__DisplayClass7_0 <>8__1; //Field offset: 0x20
		public GameCenterGuiController <>4__this; //Field offset: 0x28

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
		public <SignButtonCoroutine>d__7(int <>1__state) { }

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

	private const string logoutNote = "Are you sure, you want to logout? If you logged out, From now, your information include your level, Cars you have received, purchase , etc.,Will not be saved and we will not be held liable."; //Field offset: 0x0
	private const string loginNote = "if you logged in, all information, including your level, cars you have received, purchase, etc., trasferred we will not be held liable."; //Field offset: 0x0
	public Text titleText; //Field offset: 0x20
	public Text noteText; //Field offset: 0x28
	public Text buttontext; //Field offset: 0x30

	public GameCenterGuiController() { }

	private void OnEnable() { }

	public void SignButton() { }

	[IteratorStateMachine(typeof(<SignButtonCoroutine>d__7))]
	private IEnumerator SignButtonCoroutine() { }

}


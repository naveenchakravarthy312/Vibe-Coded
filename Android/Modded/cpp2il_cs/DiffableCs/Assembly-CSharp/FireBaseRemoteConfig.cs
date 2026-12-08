//Type is in global namespace

public class FireBaseRemoteConfig : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass5_0
	{
		public FirebaseRemoteConfig defaultInstance; //Field offset: 0x10
		public FireBaseRemoteConfig <>4__this; //Field offset: 0x18
		public Action<Task`1<Boolean>> <>9__2; //Field offset: 0x20
		public Action<Task> <>9__1; //Field offset: 0x28

		public <>c__DisplayClass5_0() { }

		internal void <Start>b__0(Task _) { }

		internal void <Start>b__1(Task _) { }

		internal void <Start>b__2(Task<Boolean> _) { }

	}

	[CompilerGenerated]
	private sealed class <SetData>d__6 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		private string <optionalVersion>5__2; //Field offset: 0x20
		private string <lastVersion>5__3; //Field offset: 0x28
		private string <specificVersion>5__4; //Field offset: 0x30
		private string <appVersion>5__5; //Field offset: 0x38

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
		public <SetData>d__6(int <>1__state) { }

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
	private sealed class <Start>d__5 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public FireBaseRemoteConfig <>4__this; //Field offset: 0x20
		private <>c__DisplayClass5_0 <>8__1; //Field offset: 0x28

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
		public <Start>d__5(int <>1__state) { }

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

	private const string VERSION_CONTROLS_KEY = "version_controls"; //Field offset: 0x0
	private static string VERSION_OPTIONAL_KEY; //Field offset: 0x0
	private static string VERSION_FORCE_KEY; //Field offset: 0x8
	private static string VERSION_SPECIFIC_KEY; //Field offset: 0x10

	private static FireBaseRemoteConfig() { }

	public FireBaseRemoteConfig() { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<SetData>d__6))]
	private IEnumerator SetData() { }

	[IteratorStateMachine(typeof(<Start>d__5))]
	private IEnumerator Start() { }

}


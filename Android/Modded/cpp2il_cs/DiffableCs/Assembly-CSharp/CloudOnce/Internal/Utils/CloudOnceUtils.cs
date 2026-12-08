namespace CloudOnce.Internal.Utils;

[Extension]
public static class CloudOnceUtils
{
	[CompilerGenerated]
	private sealed class <InvokeUnscaledTime>d__11 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public UnityAction callback; //Field offset: 0x20
		public float time; //Field offset: 0x28
		private float <startTime>5__2; //Field offset: 0x2C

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
		public <InvokeUnscaledTime>d__11(int <>1__state) { }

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
	private sealed class <InvokeUnscaledTime>d__12 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x0
		private object <>2__current; //Field offset: 0x0
		public UnityAction<T> callback; //Field offset: 0x0
		public float time; //Field offset: 0x0
		public T parameter; //Field offset: 0x0
		private float <startTime>5__2; //Field offset: 0x0

		private override object System.Collections.Generic.IEnumerator<System.Object>.Current
		{
			[DebuggerHidden]
			private get { } //Length: 40
		}

		private override object System.Collections.IEnumerator.Current
		{
			[DebuggerHidden]
			private get { } //Length: 40
		}

		[DebuggerHidden]
		public <InvokeUnscaledTime>d__12`1(int <>1__state) { }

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
	private static IAchievementUtils <AchievementUtils>k__BackingField; //Field offset: 0x0
	[CompilerGenerated]
	private static ILeaderboardUtils <LeaderboardUtils>k__BackingField; //Field offset: 0x8

	public private static IAchievementUtils AchievementUtils
	{
		[CompilerGenerated]
		 get { } //Length: 88
		[CompilerGenerated]
		private set { } //Length: 104
	}

	public private static ILeaderboardUtils LeaderboardUtils
	{
		[CompilerGenerated]
		 get { } //Length: 88
		[CompilerGenerated]
		private set { } //Length: 96
	}

	private static CloudOnceUtils() { }

	[Extension]
	public static string FromBase64StringToString(string base64String) { }

	[CompilerGenerated]
	public static IAchievementUtils get_AchievementUtils() { }

	[CompilerGenerated]
	public static ILeaderboardUtils get_LeaderboardUtils() { }

	public static string GetAlias(string className, JSONObject jsonObject, String[] aliases) { }

	[IteratorStateMachine(typeof(<InvokeUnscaledTime>d__11))]
	public static IEnumerator InvokeUnscaledTime(UnityAction callback, float time) { }

	[IteratorStateMachine(typeof(<InvokeUnscaledTime>d__12`1))]
	public static IEnumerator InvokeUnscaledTime(UnityAction<T> callback, T parameter, float time) { }

	[Extension]
	public static bool IsJson(string input) { }

	public static void SafeInvoke(Action action) { }

	public static void SafeInvoke(UnityAction unityAction) { }

	public static void SafeInvoke(Action<T> action, T param) { }

	public static void SafeInvoke(UnityAction<T> unityAction, T param) { }

	[CompilerGenerated]
	private static void set_AchievementUtils(IAchievementUtils value) { }

	[CompilerGenerated]
	private static void set_LeaderboardUtils(ILeaderboardUtils value) { }

	[Extension]
	public static string ToBase64String(string str) { }

}


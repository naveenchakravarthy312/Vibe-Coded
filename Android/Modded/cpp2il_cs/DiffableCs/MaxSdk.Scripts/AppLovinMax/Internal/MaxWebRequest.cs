namespace AppLovinMax.Internal;

public class MaxWebRequest
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Func<UnityWebRequest, IEnumerator> <>9__5_0; //Field offset: 0x8
		public static Func<UnityWebRequest, IEnumerator> <>9__6_0; //Field offset: 0x10

		private static <>c() { }

		public <>c() { }

		internal IEnumerator <Send>b__5_0(UnityWebRequest request) { }

		internal IEnumerator <SendSync>b__6_0(UnityWebRequest request) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass5_0
	{
		public Action<WebResponse> callback; //Field offset: 0x10

		public <>c__DisplayClass5_0() { }

		internal void <Send>b__1(WebResponse response) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass6_0
	{
		public WebResponse finalResponse; //Field offset: 0x10

		public <>c__DisplayClass6_0() { }

		internal void <SendSync>b__1(WebResponse response) { }

	}

	[CompilerGenerated]
	private sealed class <Send>d__5 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public Action<WebResponse> callback; //Field offset: 0x20
		public MaxWebRequest <>4__this; //Field offset: 0x28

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
		public <Send>d__5(int <>1__state) { }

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
	private sealed class <SendInternal>d__8 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public MaxWebRequest <>4__this; //Field offset: 0x20
		public Action<WebResponse> onComplete; //Field offset: 0x28
		public Func<UnityWebRequest, IEnumerator> waitFunc; //Field offset: 0x30
		private int <attempt>5__2; //Field offset: 0x38
		private UnityWebRequest <request>5__3; //Field offset: 0x40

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
		public <SendInternal>d__8(int <>1__state) { }

		private void <>m__Finally1() { }

		private void <>m__Finally2() { }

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

	private const int WaitBetweenRetriesSeconds = 1; //Field offset: 0x0
	private readonly WebRequestConfig webRequestConfig; //Field offset: 0x10
	private UnityWebRequest webRequest; //Field offset: 0x18
	private bool isSending; //Field offset: 0x20

	public MaxWebRequest(WebRequestConfig config) { }

	public void Abort() { }

	private string BuildURL() { }

	private UnityWebRequest CreateWebRequest() { }

	[IteratorStateMachine(typeof(<Send>d__5))]
	public IEnumerator Send(Action<WebResponse> callback) { }

	[IteratorStateMachine(typeof(<SendInternal>d__8))]
	private IEnumerator SendInternal(Func<UnityWebRequest, IEnumerator> waitFunc, Action<WebResponse> onComplete) { }

	public WebResponse SendSync() { }

}


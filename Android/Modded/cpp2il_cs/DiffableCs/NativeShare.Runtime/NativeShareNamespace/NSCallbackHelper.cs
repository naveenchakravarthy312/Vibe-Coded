namespace NativeShareNamespace;

public class NSCallbackHelper : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <OnApplicationFocus>d__6 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public bool focus; //Field offset: 0x20
		public NSCallbackHelper <>4__this; //Field offset: 0x28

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
		public <OnApplicationFocus>d__6(int <>1__state) { }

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

	public ShareResultCallback callback; //Field offset: 0x20
	private ShareResult result; //Field offset: 0x28
	private string shareTarget; //Field offset: 0x30
	private bool resultReceived; //Field offset: 0x38

	public NSCallbackHelper() { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<OnApplicationFocus>d__6))]
	private IEnumerator OnApplicationFocus(bool focus) { }

	public void OnShareCompleted(int resultRaw, string shareTarget) { }

	private void Update() { }

}


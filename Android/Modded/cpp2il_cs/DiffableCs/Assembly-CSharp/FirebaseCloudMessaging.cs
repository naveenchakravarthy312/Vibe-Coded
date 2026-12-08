//Type is in global namespace

public class FirebaseCloudMessaging : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <Start>d__2 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18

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
		public <Start>d__2(int <>1__state) { }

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

	private static string rewardId; //Field offset: 0x0
	private static bool oneTimeCheck; //Field offset: 0x8

	private static FirebaseCloudMessaging() { }

	public FirebaseCloudMessaging() { }

	public static string GetRewardId() { }

	public static bool OneTimeOfferCheck() { }

	private void OnMessageReceived(object sender, MessageReceivedEventArgs e) { }

	public static void ResetRewardId() { }

	[IteratorStateMachine(typeof(<Start>d__2))]
	public IEnumerator Start() { }

}


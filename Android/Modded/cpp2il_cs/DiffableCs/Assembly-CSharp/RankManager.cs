//Type is in global namespace

public class RankManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <LateStart>d__7 : IEnumerator<Object>, IEnumerator, IDisposable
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
		public <LateStart>d__7(int <>1__state) { }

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

	public static RankManager ins; //Field offset: 0x0
	public int playerRank; //Field offset: 0x20
	public UserInfo[] leaderBoard; //Field offset: 0x28
	public UserInfoLegacy[] leaderBoardLegacy; //Field offset: 0x30
	public UserInfo[] leaderBoardMyRank; //Field offset: 0x38

	public RankManager() { }

	private void Awake() { }

	public int GetRank() { }

	[IteratorStateMachine(typeof(<LateStart>d__7))]
	private IEnumerator LateStart() { }

	public void SetRank(int ranking) { }

	private void Start() { }

}


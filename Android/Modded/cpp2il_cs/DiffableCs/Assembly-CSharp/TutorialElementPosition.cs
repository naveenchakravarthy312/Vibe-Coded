//Type is in global namespace

public class TutorialElementPosition : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <SetActiveIcon>d__7 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public TutorialElementPosition <>4__this; //Field offset: 0x20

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
		public <SetActiveIcon>d__7(int <>1__state) { }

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

	public static TutorialElementPosition ins; //Field offset: 0x0
	public STRUCT_tourElementPos[] elementPosition; //Field offset: 0x20
	public GameObject BottomButtons; //Field offset: 0x28
	public GameObject VideoButton; //Field offset: 0x30

	public TutorialElementPosition() { }

	private void Awake() { }

	public void CheckActiveIconByLevel() { }

	public void OtherShopItemGetComponents() { }

	[IteratorStateMachine(typeof(<SetActiveIcon>d__7))]
	private IEnumerator SetActiveIcon() { }

	private void Start() { }

}


//Type is in global namespace

public class SingleRankController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <UseCD>d__17 : IEnumerator<Object>, IEnumerator, IDisposable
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
		public <UseCD>d__17(int <>1__state) { }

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

	public Text id; //Field offset: 0x20
	public Text txtUserName; //Field offset: 0x28
	public Text coinQuantity; //Field offset: 0x30
	public Image pic; //Field offset: 0x38
	public Image coinBox; //Field offset: 0x40
	public Image medal; //Field offset: 0x48
	public RectTransform rectTransform; //Field offset: 0x50
	public Image Diamond_prize; //Field offset: 0x58
	public Text prizeText; //Field offset: 0x60
	public Text NameText; //Field offset: 0x68
	public Image country; //Field offset: 0x70
	public Image topBackground; //Field offset: 0x78
	public Image topBackgroundBack; //Field offset: 0x80
	public Image coinBackground; //Field offset: 0x88
	public Image coinBackgroundBack; //Field offset: 0x90
	public bool isYou; //Field offset: 0x98
	private int tempNum; //Field offset: 0x9C

	public SingleRankController() { }

	public void SetInfo(int _id, string _userName, string _coinQuantity, string picture, bool isYou, bool isEvent, string location) { }

	private void Start() { }

	private void Update() { }

	[IteratorStateMachine(typeof(<UseCD>d__17))]
	public IEnumerator UseCD() { }

}


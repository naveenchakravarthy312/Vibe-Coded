//Type is in global namespace

public class NewOneTimeOfferManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <CheckAndShowPopupCoroutine>d__14 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public NewOneTimeOfferManager <>4__this; //Field offset: 0x20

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
		public <CheckAndShowPopupCoroutine>d__14(int <>1__state) { }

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
	private sealed class <PopUpNewMethod>d__12 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public NewOneTimeOfferManager <>4__this; //Field offset: 0x20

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
		public <PopUpNewMethod>d__12(int <>1__state) { }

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

	public static NewOneTimeOfferManager Instance; //Field offset: 0x0
	private static bool isOneTimeOfferBoxInParking; //Field offset: 0x8
	private static bool isActive; //Field offset: 0x9
	[SerializeField]
	private SpecialOfferPopup specialOfferPopupPrefab; //Field offset: 0x20
	[SerializeField]
	private SpecialOfferPopup specialOfferPopupPrefabTablet; //Field offset: 0x28
	[SerializeField]
	private NewOneTimeOfferTriple offers; //Field offset: 0x30
	[SerializeField]
	public Transform windowParent; //Field offset: 0x38
	private DateTime startTime; //Field offset: 0x40
	private bool popUpCalled; //Field offset: 0x48

	public NewOneTimeOfferManager() { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<CheckAndShowPopupCoroutine>d__14))]
	public IEnumerator CheckAndShowPopupCoroutine() { }

	public static void GiveRewards() { }

	[IteratorStateMachine(typeof(<PopUpNewMethod>d__12))]
	public IEnumerator PopUpNewMethod() { }

	public static void Reset() { }

	public static void SetOneTimeOfferBoxNotInParking() { }

	public static void ShowPopup() { }

	private void Start() { }

	private void Update() { }

}


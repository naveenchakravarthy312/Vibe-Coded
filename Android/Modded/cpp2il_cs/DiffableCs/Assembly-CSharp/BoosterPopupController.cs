//Type is in global namespace

public class BoosterPopupController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <HidePopup>d__12 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public BoosterPopupController <>4__this; //Field offset: 0x20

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
		public <HidePopup>d__12(int <>1__state) { }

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

	public RectTransform oneLinePopup; //Field offset: 0x20
	public Transform popup; //Field offset: 0x28
	public Transform speedBoosterIcon; //Field offset: 0x30
	public Transform earningIncreaseIcon; //Field offset: 0x38
	public GameObject spineItem; //Field offset: 0x40
	public GameObject watchVideoItem; //Field offset: 0x48
	public GameObject raceLineItem; //Field offset: 0x50
	public GameObject helicopterItem; //Field offset: 0x58
	public GameObject tycoonBoosterItem; //Field offset: 0x60
	public Animator anim; //Field offset: 0x68

	public BoosterPopupController() { }

	private void ClearPopup() { }

	public void EarningIncreaseButton() { }

	[IteratorStateMachine(typeof(<HidePopup>d__12))]
	private IEnumerator HidePopup() { }

	private void PopupSize(int size) { }

	public void SpeedBoosterButton() { }

}


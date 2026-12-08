//Type is in global namespace

public class BigOfferGuiController : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <DownloadOfferBanner>d__8 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public string url; //Field offset: 0x20
		public BigOfferGuiController <>4__this; //Field offset: 0x28
		private UnityWebRequest <_www>5__2; //Field offset: 0x30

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
		public <DownloadOfferBanner>d__8(int <>1__state) { }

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
	private sealed class <TimeoutPage>d__10 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public BigOfferGuiController <>4__this; //Field offset: 0x20
		private float <timer>5__2; //Field offset: 0x28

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
		public <TimeoutPage>d__10(int <>1__state) { }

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

	public GameObject[] offItems; //Field offset: 0x20
	public Text[] diamondCount; //Field offset: 0x28
	public Text[] price; //Field offset: 0x30
	public Image offerImg; //Field offset: 0x38
	public string icon_name; //Field offset: 0x40

	public void _180DiamondButton() { }

	public void _2550DiamondButton() { }

	public void _30DiamondButton() { }

	public void _420DiamondButton() { }

	public void _5700DiamondButton() { }

	public void _960DiamondButton() { }

	public BigOfferGuiController() { }

	[CompilerGenerated]
	private void <SetOfferImage>b__7_0(string callback) { }

	public void CloseWindow() { }

	[IteratorStateMachine(typeof(<DownloadOfferBanner>d__8))]
	private IEnumerator DownloadOfferBanner(string url) { }

	public void GetOfferbutton() { }

	private void InitializedItems() { }

	private bool LoadOfferIconFromCache() { }

	private void SetOfferImage() { }

	private void Start() { }

	[IteratorStateMachine(typeof(<TimeoutPage>d__10))]
	private IEnumerator TimeoutPage() { }

}


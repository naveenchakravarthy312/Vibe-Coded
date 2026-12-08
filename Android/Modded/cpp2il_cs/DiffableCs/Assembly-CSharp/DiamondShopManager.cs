//Type is in global namespace

public class DiamondShopManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <OpenBigOfferWindow>d__21 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public DiamondShopManager <>4__this; //Field offset: 0x20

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
		public <OpenBigOfferWindow>d__21(int <>1__state) { }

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
	private sealed class <ReverseTimer>d__22 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public DiamondShopManager <>4__this; //Field offset: 0x20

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
		public <ReverseTimer>d__22(int <>1__state) { }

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

	public static DiamondShopManager ins; //Field offset: 0x0
	[HideInInspector]
	public String[] _id; //Field offset: 0x20
	[HideInInspector]
	public Int32[] count; //Field offset: 0x28
	[HideInInspector]
	public String[] discount; //Field offset: 0x30
	[HideInInspector]
	public String[] price; //Field offset: 0x38
	[HideInInspector]
	public String[] type; //Field offset: 0x40
	[HideInInspector]
	public String[] sku; //Field offset: 0x48
	[HideInInspector]
	public int day_time_warp; //Field offset: 0x50
	[HideInInspector]
	public int hours; //Field offset: 0x54
	[HideInInspector]
	public int min; //Field offset: 0x58
	[HideInInspector]
	public int sec; //Field offset: 0x5C
	public GameObject bigOfferPrefab; //Field offset: 0x60
	public int offerDiamondCount; //Field offset: 0x68
	public string offerDiamondPrice; //Field offset: 0x70
	public bool bigOfferLoaded; //Field offset: 0x78

	public DiamondShopManager() { }

	private void Awake() { }

	private void InitValue(int i) { }

	private void LoadOfferDiamond() { }

	public void LoadShopItemsFromServer(string result) { }

	[IteratorStateMachine(typeof(<OpenBigOfferWindow>d__21))]
	public IEnumerator OpenBigOfferWindow() { }

	[IteratorStateMachine(typeof(<ReverseTimer>d__22))]
	private IEnumerator ReverseTimer() { }

	public void SetOfferDiamondValue(int count, string price) { }

	private void Start() { }

}


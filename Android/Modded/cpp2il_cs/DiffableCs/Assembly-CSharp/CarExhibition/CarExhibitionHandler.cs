namespace CarExhibition;

public class CarExhibitionHandler : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Func<CarExhibitionResult, Int32> <>9__15_0; //Field offset: 0x8

		private static <>c() { }

		public <>c() { }

		internal int <FillExhibitionPage>b__15_0(CarExhibitionResult s) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass15_0
	{
		public GameObject exhibitionItem; //Field offset: 0x10
		public CarExhibitionHandler <>4__this; //Field offset: 0x18

		public <>c__DisplayClass15_0() { }

		internal void <FillExhibitionPage>b__1() { }

	}

	[CompilerGenerated]
	private sealed class <FillExhibitionPage>d__15 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public List<CarExhibitionResult> carExhibitionCallBack; //Field offset: 0x20
		public CarExhibitionHandler <>4__this; //Field offset: 0x28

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
		public <FillExhibitionPage>d__15(int <>1__state) { }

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

	public static CarExhibitionHandler ins; //Field offset: 0x0
	public CarExhibitionModel carExhibitionCallBack; //Field offset: 0x20
	public List<String> skulist; //Field offset: 0x28
	private List<GameObject> showRoomItems; //Field offset: 0x30
	private bool resultLoaded; //Field offset: 0x38
	public GameObject carExhibitionPrefab; //Field offset: 0x40
	public GameObject carExhibitionPrefabEvent; //Field offset: 0x48
	public Transform instantiationParent; //Field offset: 0x50
	public GameObject newCarPage; //Field offset: 0x58
	public GameObject carExhibitionPage; //Field offset: 0x60
	public String[] eventPrices; //Field offset: 0x68

	public CarExhibitionHandler() { }

	[CompilerGenerated]
	private void <LoadData>b__13_0(CarExhibitionUtilities callback) { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<FillExhibitionPage>d__15))]
	public IEnumerator FillExhibitionPage(List<CarExhibitionResult> carExhibitionCallBack) { }

	public void GiveReward(int rewardedCarIndex) { }

	public void LoadData() { }

	private void LoadDataFromCache() { }

	public void LoadExhibitionData(List<CarExhibitionResult> carExhibitionCallBack) { }

	public void OnClickedBuy(int id) { }

	public void SetReward(string sku) { }

}


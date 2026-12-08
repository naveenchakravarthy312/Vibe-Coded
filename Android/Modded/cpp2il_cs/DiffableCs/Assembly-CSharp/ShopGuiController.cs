//Type is in global namespace

public class ShopGuiController : MonoBehaviour, ISuperScrollRectDataProvider
{
	[CompilerGenerated]
	private sealed class <StartWithDelay>d__34 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public ShopGuiController <>4__this; //Field offset: 0x20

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
		public <StartWithDelay>d__34(int <>1__state) { }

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

	public static ShopGuiController ins; //Field offset: 0x0
	[Header("shops windows gameobjects")]
	public GameObject CarShop; //Field offset: 0x20
	public GameObject UpgradeShop; //Field offset: 0x28
	public GameObject BoostShop; //Field offset: 0x30
	[Header("Buttons")]
	public Image CarShopButton; //Field offset: 0x38
	public Image UpgradeShopButton; //Field offset: 0x40
	public Image BoostShopButton; //Field offset: 0x48
	public GameObject carShopText; //Field offset: 0x50
	public GameObject upgradeShopText; //Field offset: 0x58
	public GameObject BoostShopText; //Field offset: 0x60
	public GameObject carShopItemPattern; //Field offset: 0x68
	public GameObject carShopScrollContent; //Field offset: 0x70
	public List<STRUCT_car> Datas; //Field offset: 0x78
	[SerializeField]
	private Scrollbar _scrollbar; //Field offset: 0x80
	private int loadedCar; //Field offset: 0x88
	private int loadedCarBack; //Field offset: 0x8C
	private int lastLoadedCar; //Field offset: 0x90
	private int lastLoadedCarBack; //Field offset: 0x94
	private float lastScroll; //Field offset: 0x98
	public Sprite[] topButton; //Field offset: 0xA0
	private Sprite[] carsSprite; //Field offset: 0xA8
	private Color32 activeColor; //Field offset: 0xB0
	private Color32 deactiveColor; //Field offset: 0xB4
	private bool firstTimeLoad; //Field offset: 0xB8
	private bool firstTime; //Field offset: 0xB9
	private bool proccesing; //Field offset: 0xBA
	private bool fillCalled; //Field offset: 0xBB
	private bool test; //Field offset: 0xBC
	[Header("Basic")]
	public SuperScrollRect ScrollRect; //Field offset: 0xC0

	public ShopGuiController() { }

	private void Awake() { }

	public void CheckFreeOtherShop() { }

	public void ClearShopList() { }

	protected override void DoAwake() { }

	public void FillCarShopItems() { }

	public override int GetCellCount() { }

	private void OnEnable() { }

	public void OpenBoostShop() { }

	public void OpenCarShop() { }

	public void OpenUpgradeShop() { }

	public override void SetCell(GameObject item, int i) { }

	[IteratorStateMachine(typeof(<StartWithDelay>d__34))]
	private IEnumerator StartWithDelay() { }

	private void Test() { }

	private void TextButtonColorGoToBoostShop() { }

	private void TextButtonColorGoToCarShop() { }

	private void TextButtonColorGoToUpgradeShop() { }

	public void ToggleOpenStatus() { }

}


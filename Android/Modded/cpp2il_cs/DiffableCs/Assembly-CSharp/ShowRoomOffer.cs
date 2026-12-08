//Type is in global namespace

public class ShowRoomOffer : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <OpenSaleCarPage>d__39 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public ShowRoomOffer <>4__this; //Field offset: 0x20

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
		public <OpenSaleCarPage>d__39(int <>1__state) { }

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

	public static ShowRoomOffer ins; //Field offset: 0x0
	public GameObject showOfferSalesObj; //Field offset: 0x20
	public GameObject imageObjects; //Field offset: 0x28
	public Text discountText; //Field offset: 0x30
	public Text oldPriceText; //Field offset: 0x38
	public Text newPriceText; //Field offset: 0x40
	public Text levelUpText; //Field offset: 0x48
	public Image redLine; //Field offset: 0x50
	public Image discountImage; //Field offset: 0x58
	public GameObject buyButton; //Field offset: 0x60
	public GameObject noThanks; //Field offset: 0x68
	public List<String> priceList; //Field offset: 0x70
	public List<String> oldpriceList; //Field offset: 0x78
	public List<String> skulist; //Field offset: 0x80
	public List<CarExhibitionResult> carexibitionModel; //Field offset: 0x88
	[Range(1, 20)]
	public int minimuCarThreshold; //Field offset: 0x90
	[Range(0, 100)]
	public int discount; //Field offset: 0x94
	public int car_Level_Id; //Field offset: 0x98
	public float oldPrice; //Field offset: 0x9C
	public float newPrice; //Field offset: 0xA0
	public string skuString; //Field offset: 0xA8
	private bool IsLoaded; //Field offset: 0xB0
	public GameObject oldPriceEvent; //Field offset: 0xB8
	public GameObject LineEvent; //Field offset: 0xC0
	public GameObject line; //Field offset: 0xC8
	public GameObject newPriceEvent; //Field offset: 0xD0
	public GameObject oldPriceobject; //Field offset: 0xD8
	public GameObject newPriceobject; //Field offset: 0xE0
	public GameObject badge; //Field offset: 0xE8
	private bool changedSizeToIpad; //Field offset: 0xF0

	public ShowRoomOffer() { }

	private void Awake() { }

	public void BuyCar() { }

	private void CheckEvent(CarExhibitionResult carExhibitionResult) { }

	public bool CheckTimeToShowSaleCar() { }

	public void CloseSaleCarPage() { }

	public void LoadData() { }

	[IteratorStateMachine(typeof(<OpenSaleCarPage>d__39))]
	public IEnumerator OpenSaleCarPage() { }

	public void SetDetails(CarExhibitionResult carExhibitionResult) { }

	public void SetPreDetailsToCall() { }

	public void SetSaleCarTime() { }

}


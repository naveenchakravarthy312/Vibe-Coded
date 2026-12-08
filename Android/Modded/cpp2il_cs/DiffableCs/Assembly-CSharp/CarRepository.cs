//Type is in global namespace

public class CarRepository : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Func<Boolean> <>9__19_0; //Field offset: 0x8

		private static <>c() { }

		public <>c() { }

		internal bool <CheckForCarShopTag>b__19_0() { }

	}

	[CompilerGenerated]
	private sealed class <CheckForCarShopTag>d__19 : IEnumerator<Object>, IEnumerator, IDisposable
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
		public <CheckForCarShopTag>d__19(int <>1__state) { }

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

	public static CarRepository ins; //Field offset: 0x0
	public static STRUCT_car[] cars; //Field offset: 0x8
	public static STRUCT_order[] carOrder; //Field offset: 0x10
	public static int lastFreeCar; //Field offset: 0x18
	public static int carsLength; //Field offset: 0x1C
	public GameObject plate; //Field offset: 0x20
	public bool checkedCarsState; //Field offset: 0x28
	public string carAssetsUrl; //Field offset: 0x30
	public string carOrderAssetsUrl; //Field offset: 0x38
	public ENUM_raceType gameType; //Field offset: 0x40

	public CarRepository() { }

	public static void AddToBeingBought(int carIndex) { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<CheckForCarShopTag>d__19))]
	public IEnumerator CheckForCarShopTag() { }

	public static STRUCT_car[] GetAllCars() { }

	public static STRUCT_car GetButtonCar() { }

	public static STRUCT_car GetCarByIndex(int carIndex) { }

	public static int GetCarsLength() { }

	public static STRUCT_order GetGift() { }

	private static STRUCT_car GetLastByDiamondCar() { }

	public static int GetLastFreeCar() { }

	public static STRUCT_car GetVideoButtonCar() { }

	public void IncreaseCurrentCarsEarning() { }

	public void LoadCarLatestCosts() { }

	public void MemberShipCarsSpeed() { }

	public void SaveCarLatestCosts() { }

	public void SetItemState() { }

	public void SetLastFreeCar(int i) { }

	public void UpdateCarsSpeed() { }

}


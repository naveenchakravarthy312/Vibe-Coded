//Type is in global namespace

public class FreeUpgradeHudManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action<Boolean> <>9__14_0; //Field offset: 0x8

		private static <>c() { }

		public <>c() { }

		internal void <PurchaseByAd>b__14_0(bool callBack) { }

	}

	public static bool rewarded; //Field offset: 0x0
	private static Action<Boolean> _callBack; //Field offset: 0x8
	private static bool isUpgrade; //Field offset: 0x10
	public Animator animator; //Field offset: 0x20
	private bool isCurrentCar; //Field offset: 0x28
	public Image currentCar; //Field offset: 0x30
	public Image newCar; //Field offset: 0x38
	public Text currentCarName; //Field offset: 0x40
	public Text newCarName; //Field offset: 0x48
	public Slider speedSlider; //Field offset: 0x50
	public Slider EarningsSlider; //Field offset: 0x58

	public FreeUpgradeHudManager() { }

	public void AdsReward() { }

	public void GiveReward() { }

	public void NotPurchase() { }

	private void OnApplicationPause(bool pauseStatus) { }

	public void PurchaseByAd() { }

	public void PurchaseByDiamond() { }

	public void SetFreeUpgradeWindow(int carLevel, int addedCar, Action<Boolean> callback) { }

}


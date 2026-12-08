//Type is in global namespace

public class CongratulatonManeger : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass24_0
	{
		public CongratulatonManeger <>4__this; //Field offset: 0x10
		public ENUM_OtherShopItemType itemType; //Field offset: 0x18
		public int percent; //Field offset: 0x1C
		public Sprite icon; //Field offset: 0x20

		public <>c__DisplayClass24_0() { }

		internal void <SetOtherShopCongratonEvent>b__0(bool callback) { }

	}

	[CompilerGenerated]
	private sealed class <OpenOtherShop>d__29 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public CongratulatonManeger <>4__this; //Field offset: 0x20
		public Action<Boolean> callback; //Field offset: 0x28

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
		public <OpenOtherShop>d__29(int <>1__state) { }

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
	private sealed class <ShowRewards>d__28 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public int diamonds; //Field offset: 0x20
		public CongratulatonManeger <>4__this; //Field offset: 0x28
		public int times; //Field offset: 0x30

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
		public <ShowRewards>d__28(int <>1__state) { }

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

	public static CongratulatonManeger ins; //Field offset: 0x0
	public GameObject congratulatonPage; //Field offset: 0x20
	public CongratulatonGuiManager CongratulatonGuiManager; //Field offset: 0x28
	public GameObject diamondCollect; //Field offset: 0x30
	private ENUM_wrapState _enumWrapState; //Field offset: 0x38
	private ENUM_questPrizeType _enumQuestBonus; //Field offset: 0x3C
	private ENUM_congratulatonState _enumCongratulatonState; //Field offset: 0x40
	private ENUM_shopRewardType _enumShopRewardType; //Field offset: 0x44
	private ENUM_boosterReward _enumBoosterReward; //Field offset: 0x48
	public GameObject congratsObject1; //Field offset: 0x50
	public GameObject congratsObject2; //Field offset: 0x58
	private int shopCount; //Field offset: 0x60
	private int questPrize; //Field offset: 0x64
	private double coinValue; //Field offset: 0x68

	public CongratulatonManeger() { }

	[CompilerGenerated]
	private void <ConfirmAdsButton>b__27_0(bool callBack) { }

	private void Awake() { }

	public void ConfirmAdsButton() { }

	public void ConfrimButton() { }

	public void ExitButton() { }

	public void FirstCrossCongratulation() { }

	public void GiveReward() { }

	[IteratorStateMachine(typeof(<OpenOtherShop>d__29))]
	private IEnumerator OpenOtherShop(Action<Boolean> callback) { }

	public void RankCongratulation() { }

	public void SecondCrossCongratulation() { }

	public void SetCongratulatonEvent(ENUM_luckyBonus enumLuckyBonus) { }

	public void SetOtherShopCongratonEvent(ENUM_OtherShopItemType itemType, Sprite icon, int percent) { }

	public void SetQuestCongratuatonEvent(ENUM_questPrizeType enumQuestBonus, int prize) { }

	public void SetRewardBoxCongratulationEvent(EnumRewardBoxType rewardBoxType) { }

	public void SetShopCongratuatonEvent(ENUM_shopRewardType enumShopRewardType, int count) { }

	public void SetSpeedBoosterRewardCongratuatonEvent(ENUM_boosterReward enumBoosterReward, double coin) { }

	public void SetWrapCongratulatonEvent(ENUM_wrapState enumWrapState, string coin) { }

	[IteratorStateMachine(typeof(<ShowRewards>d__28))]
	public IEnumerator ShowRewards(int diamonds, int times) { }

	public void TapToCloseGoLower() { }

}


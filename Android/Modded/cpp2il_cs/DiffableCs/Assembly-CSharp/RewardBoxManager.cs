//Type is in global namespace

public class RewardBoxManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <CheckForRewardBox>d__15 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public RewardBoxManager <>4__this; //Field offset: 0x20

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
		public <CheckForRewardBox>d__15(int <>1__state) { }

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
	private sealed class <DelayStart>d__11 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public RewardBoxManager <>4__this; //Field offset: 0x20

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
		public <DelayStart>d__11(int <>1__state) { }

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

	internal enum EnumRewardBoxType
	{
		FreeGem = 0,
		FreeCar = 1,
		Earning5X = 2,
		TimeWarp = 3,
	}

	public static RewardBoxManager ins; //Field offset: 0x0
	public bool timeToDropRewardBox; //Field offset: 0x20
	public Sprite[] rewardSprites; //Field offset: 0x28
	public String[] rewardMessages; //Field offset: 0x30
	public String[] congratPageMessages; //Field offset: 0x38
	public Text rewardMessage; //Field offset: 0x40
	public Image rewardSprite; //Field offset: 0x48
	private EnumRewardBoxType rewardType; //Field offset: 0x50

	public RewardBoxManager() { }

	[CompilerGenerated]
	private void <OnClaimClick>b__17_0(bool callBack) { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<CheckForRewardBox>d__15))]
	private IEnumerator CheckForRewardBox() { }

	private void CountDown() { }

	private void CountDownSpecialOffer() { }

	[IteratorStateMachine(typeof(<DelayStart>d__11))]
	private IEnumerator DelayStart() { }

	public EnumRewardBoxType GetCongratsRewardType() { }

	public Sprite GetRewardSprite(EnumRewardBoxType rewardBoxType) { }

	public string GetRewardTextCongrats(EnumRewardBoxType rewardBoxType) { }

	public void GiveReward() { }

	public void NextRewardType() { }

	public void OnBoxClick() { }

	public void OnClaimClick() { }

	public void SetRewardBoxPage() { }

	private void Start() { }

	private void Update() { }

}


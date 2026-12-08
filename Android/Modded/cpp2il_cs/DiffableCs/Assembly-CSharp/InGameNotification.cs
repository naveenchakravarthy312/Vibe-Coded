//Type is in global namespace

public class InGameNotification : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <ShowShopFreeTag>d__13 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public int delay; //Field offset: 0x20
		public InGameNotification <>4__this; //Field offset: 0x28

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
		public <ShowShopFreeTag>d__13(int <>1__state) { }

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

	public static InGameNotification ins; //Field offset: 0x0
	private InGameNotificationGuiController notificationGui; //Field offset: 0x20
	private bool adsVideo; //Field offset: 0x28

	public InGameNotification() { }

	private void Awake() { }

	public void CheckComplateAchievmentQuest(int carIndex = 0) { }

	public void CheckComplateAdsQuest() { }

	public void CheckComplateMergeQuest() { }

	public void DoneQuestOpenItem() { }

	public void HideDailyRewardTag() { }

	public void HideShopFreeTag() { }

	public void HideShopFreeTags() { }

	public void HideShowFreeGemTag() { }

	public void HideSpineFreeTag() { }

	public void HideVideoCarTag() { }

	private void OnApplicationPause(bool pauseStatus) { }

	public void ShowDailyRewardTag() { }

	public void ShowFreeGemTag() { }

	public void ShowShopFreeTag() { }

	[IteratorStateMachine(typeof(<ShowShopFreeTag>d__13))]
	private IEnumerator ShowShopFreeTag(int delay) { }

	public void ShowSpineFreeTag() { }

	public void ShowVideoCarTag() { }

	private void Start() { }

}


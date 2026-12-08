//Type is in global namespace

public class LeaderBoardHudManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <FillLeaderboard>d__60 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public LeaderBoardHudManager <>4__this; //Field offset: 0x20
		public UserInfo[] items; //Field offset: 0x28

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
		public <FillLeaderboard>d__60(int <>1__state) { }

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
	private sealed class <FillLeaderboardLegacy>d__70 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public LeaderBoardHudManager <>4__this; //Field offset: 0x20
		public string wichGroup; //Field offset: 0x28
		public UserInfoLegacy[] items; //Field offset: 0x30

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
		public <FillLeaderboardLegacy>d__70(int <>1__state) { }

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
	private sealed class <FillLeaderboardMyRank>d__57 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public LeaderBoardHudManager <>4__this; //Field offset: 0x20
		public UserInfo[] items; //Field offset: 0x28
		public int firstRank; //Field offset: 0x30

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
		public <FillLeaderboardMyRank>d__57(int <>1__state) { }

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
	private sealed class <SetScrollViewPosition>d__59 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public LeaderBoardHudManager <>4__this; //Field offset: 0x20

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
		public <SetScrollViewPosition>d__59(int <>1__state) { }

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

	internal class PreventClickDrag : ScrollRect
	{
		public static PreventClickDrag ins; //Field offset: 0x0

		public PreventClickDrag() { }

		public virtual void OnBeginDrag(PointerEventData eventData) { }

		public virtual void OnDrag(PointerEventData eventData) { }

		public virtual void OnEndDrag(PointerEventData eventData) { }

	}

	public static LeaderBoardHudManager ins; //Field offset: 0x0
	private static bool lastLoadIsNext; //Field offset: 0x8
	public Text errorMessageText; //Field offset: 0x20
	public Text HudRank; //Field offset: 0x28
	public Text RankWindowRankText; //Field offset: 0x30
	public Text youRank; //Field offset: 0x38
	public Text youPrice; //Field offset: 0x40
	public Image youPic; //Field offset: 0x48
	public Image medal; //Field offset: 0x50
	public Image yourNationality; //Field offset: 0x58
	private Color32 activeColor; //Field offset: 0x60
	private Color32 deactiveColor; //Field offset: 0x64
	public GameObject itemPrefab; //Field offset: 0x68
	public GameObject leaderboardScrollView; //Field offset: 0x70
	public GameObject content; //Field offset: 0x78
	public GameObject contentLegacy; //Field offset: 0x80
	public GameObject contentMyRank; //Field offset: 0x88
	public GameObject problemNetPage; //Field offset: 0x90
	public GameObject nextPage; //Field offset: 0x98
	public GameObject lastPage; //Field offset: 0xA0
	public GameObject pageItemLoader; //Field offset: 0xA8
	public GameObject tempBackGround; //Field offset: 0xB0
	public float scrollMaxAnchor; //Field offset: 0xB8
	public float scrollMinAnchor; //Field offset: 0xBC
	public float upper; //Field offset: 0xC0
	public float downer; //Field offset: 0xC4
	public GameObject yourItem; //Field offset: 0xC8
	public Transform upPlayerRankPos; //Field offset: 0xD0
	public Transform downPlayerRankPos; //Field offset: 0xD8
	public Sprite myRankBox; //Field offset: 0xE0
	public Sprite[] medals; //Field offset: 0xE8
	public bool SetMyDataFromJson; //Field offset: 0xF0
	public string myCoinQuantity; //Field offset: 0xF8
	public float MaxRateDiv; //Field offset: 0x100
	public float maxAnchor; //Field offset: 0x104
	public float minAnchor; //Field offset: 0x108
	public Image Diamond_prize; //Field offset: 0x110
	public Text prizeText; //Field offset: 0x118
	public Text NameText; //Field offset: 0x120
	public List<GameObject> leaderboardItems; //Field offset: 0x128
	public List<GameObject> leaderboardItemsLegacy; //Field offset: 0x130
	public List<GameObject> leaderboardItemsMyRank; //Field offset: 0x138
	private bool leaderboardItemsInstantiated; //Field offset: 0x140
	private bool leaderboardItemsLegacyInstantiated; //Field offset: 0x141
	private bool leaderboardItemsMyRankInstantiated; //Field offset: 0x142
	public float lastLeaderboardGetTime; //Field offset: 0x144
	public float leaderboardGetTimePeriod; //Field offset: 0x148
	public bool isLBFilled; //Field offset: 0x14C
	public bool isLBFilledMyRank; //Field offset: 0x14D
	public bool processingMyRank; //Field offset: 0x14E
	public bool nextDone; //Field offset: 0x14F
	public bool backDone; //Field offset: 0x150
	public int idLegacy; //Field offset: 0x154
	public bool isFirst; //Field offset: 0x158
	private bool attackActive; //Field offset: 0x159
	public int loadedTimes; //Field offset: 0x15C

	private static LeaderBoardHudManager() { }

	public LeaderBoardHudManager() { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<FillLeaderboard>d__60))]
	public IEnumerator FillLeaderboard(UserInfo[] items) { }

	[IteratorStateMachine(typeof(<FillLeaderboardLegacy>d__70))]
	public IEnumerator FillLeaderboardLegacy(UserInfoLegacy[] items, string wichGroup) { }

	[IteratorStateMachine(typeof(<FillLeaderboardMyRank>d__57))]
	public IEnumerator FillLeaderboardMyRank(UserInfo[] items, int firstRank = -1) { }

	private void LeaderboardTutorial() { }

	public void RestartAndOpenLegacy() { }

	public void SetDeactiveYourItem() { }

	public void SetRankWindowRankText(int rank) { }

	[IteratorStateMachine(typeof(<SetScrollViewPosition>d__59))]
	private IEnumerator SetScrollViewPosition(float delay) { }

	public void SetVisibleRankitem(bool isVisble, bool isUp) { }

	public void SetYouRankItem(string totalCoin) { }

	public void ShowErrorMessageInsteadOfLeaderBoard(string errorMessage) { }

	public void showLeaderBoard(string wichGroup = "nakama", bool FromSuccess = false) { }

	private void Start() { }

}


//Type is in global namespace

public class RacePathLimitationManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <LateStart>d__18 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public RacePathLimitationManager <>4__this; //Field offset: 0x20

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
		public <LateStart>d__18(int <>1__state) { }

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
	private sealed class <SignAnimation>d__29 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public RacePathLimitationManager <>4__this; //Field offset: 0x20
		private int <i>5__2; //Field offset: 0x28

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
		public <SignAnimation>d__29(int <>1__state) { }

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

	public static RacePathLimitationManager ins; //Field offset: 0x0
	public GameObject singleSign; //Field offset: 0x20
	private Transform SignsParent; //Field offset: 0x28
	public Transform racePathStatistic; //Field offset: 0x30
	public Transform startPointTransform; //Field offset: 0x38
	private float heightOfSingleSign; //Field offset: 0x40
	private int currentLevelIndex; //Field offset: 0x44
	private int levelSignCount; //Field offset: 0x48
	private List<Transform> signs; //Field offset: 0x50
	private byte lastTurnedOnIndex; //Field offset: 0x58
	private Color color; //Field offset: 0x5C
	public TextMesh statisticPrefab; //Field offset: 0x70
	private TextMesh InstantiatedStatistic; //Field offset: 0x78
	public SpriteRenderer endPointFlag; //Field offset: 0x80
	private Coroutine SignAnimationCorutine; //Field offset: 0x88
	public Sprite[] signSprite; //Field offset: 0x90
	public Sprite[] allSprites; //Field offset: 0x98

	public RacePathLimitationManager() { }

	private void Awake() { }

	public void ChangeFlagAndSignsColor(int index) { }

	private void DeletePreviousSigns() { }

	public void GenerateACompleteStatistic(bool isForLevelUp) { }

	public void GenerateSigns() { }

	public int GetRacePathCapacity() { }

	[IteratorStateMachine(typeof(<LateStart>d__18))]
	private IEnumerator LateStart() { }

	private void PositioningSigns() { }

	private void PositioningStatisticText() { }

	[IteratorStateMachine(typeof(<SignAnimation>d__29))]
	private IEnumerator SignAnimation() { }

	public void TurnOffLastSign() { }

	public void TurnOnLastSign() { }

	public void UpdateCurrentLevel() { }

	private void UpdateStatisticText() { }

}


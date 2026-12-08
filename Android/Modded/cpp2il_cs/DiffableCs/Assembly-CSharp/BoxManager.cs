//Type is in global namespace

public class BoxManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <CheckForVIP>d__19 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public BoxManager <>4__this; //Field offset: 0x20
		private WaitForSeconds <x>5__2; //Field offset: 0x28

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
		public <CheckForVIP>d__19(int <>1__state) { }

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
	private sealed class <DelayStart>d__10 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public BoxManager <>4__this; //Field offset: 0x20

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
		public <DelayStart>d__10(int <>1__state) { }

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
	private sealed class <MakingRandomBox>d__12 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public BoxManager <>4__this; //Field offset: 0x20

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
		public <MakingRandomBox>d__12(int <>1__state) { }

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
	private sealed class <MakingStartRandomBox>d__16 : IEnumerator<Object>, IEnumerator, IDisposable
	{
		private int <>1__state; //Field offset: 0x10
		private object <>2__current; //Field offset: 0x18
		public int time; //Field offset: 0x20
		public BoxManager <>4__this; //Field offset: 0x28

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
		public <MakingStartRandomBox>d__16(int <>1__state) { }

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

	public static BoxManager ins; //Field offset: 0x0
	private int makingTime; //Field offset: 0x20
	private List<boxQueue> bonusBoxQueue; //Field offset: 0x28
	public Sprite[] boxSprite; //Field offset: 0x30
	public AudioClip openBox; //Field offset: 0x38
	public bool RewardBoxIsInParking; //Field offset: 0x40
	public bool CrossSellingIsInParking; //Field offset: 0x41
	public bool getBonusBox; //Field offset: 0x42
	public bool vipInLot; //Field offset: 0x43

	public BoxManager() { }

	[CompilerGenerated]
	private bool <CheckForVIP>b__19_0() { }

	private void Awake() { }

	[IteratorStateMachine(typeof(<CheckForVIP>d__19))]
	public IEnumerator CheckForVIP() { }

	[IteratorStateMachine(typeof(<DelayStart>d__10))]
	private IEnumerator DelayStart() { }

	public void InstantiateBox(int carIndex, ENUM_boxMode enumBoxMode, int slotIndex = -1) { }

	public void InstantiateBoxVIP() { }

	public void LoadBoxQueue() { }

	public void MakingBonusBox(int count, ENUM_boxMode boxMode, int carIndex) { }

	public void MakingBonusBoxDailyReward(int count, ENUM_boxMode boxMode, int carIndex) { }

	public void MakingBoxQueue() { }

	[IteratorStateMachine(typeof(<MakingRandomBox>d__12))]
	private IEnumerator MakingRandomBox() { }

	[IteratorStateMachine(typeof(<MakingStartRandomBox>d__16))]
	public IEnumerator MakingStartRandomBox(int time) { }

	public void NewCarForDailyReward(int count, ENUM_boxMode boxMode, int lastIndexCar) { }

	public void PlayAnimaitionAndSoundAfterBonusBox() { }

	public void PlayAnimaitionAndSoundAfterBonusBox(int i) { }

	public void SaveBoxQueue() { }

	public void StartAfterLevelUp() { }

}


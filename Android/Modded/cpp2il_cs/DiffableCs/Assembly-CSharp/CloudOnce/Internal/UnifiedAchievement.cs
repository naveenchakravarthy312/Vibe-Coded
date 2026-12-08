namespace CloudOnce.Internal;

public class UnifiedAchievement
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass15_0
	{
		public UnifiedAchievement <>4__this; //Field offset: 0x10
		public Action<CloudRequestResult`1<Boolean>> onComplete; //Field offset: 0x18

		public <>c__DisplayClass15_0() { }

		internal void <Unlock>b__0(CloudRequestResult<Boolean> response) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass16_0
	{
		public UnifiedAchievement <>4__this; //Field offset: 0x10
		public Action<CloudRequestResult`1<Boolean>> onComplete; //Field offset: 0x18

		public <>c__DisplayClass16_0() { }

		internal void <Reveal>b__0(CloudRequestResult<Boolean> response) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass18_0
	{
		public UnifiedAchievement <>4__this; //Field offset: 0x10
		public double progress; //Field offset: 0x18
		public Action<CloudRequestResult`1<Boolean>> onComplete; //Field offset: 0x20

		public <>c__DisplayClass18_0() { }

		internal void <Increment>b__0(CloudRequestResult<Boolean> response) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass19_0
	{
		public UnifiedAchievement <>4__this; //Field offset: 0x10
		public double progress; //Field offset: 0x18

		public <>c__DisplayClass19_0() { }

		internal void <UpdateData>b__0(CloudRequestResult<Boolean> response) { }

		internal void <UpdateData>b__1(CloudRequestResult<Boolean> response) { }

		internal void <UpdateData>b__2(CloudRequestResult<Boolean> response) { }

	}

	private readonly string internalID; //Field offset: 0x10
	private bool isAchievementHidden; //Field offset: 0x18
	private double achievementProgress; //Field offset: 0x20
	[CompilerGenerated]
	private string <ID>k__BackingField; //Field offset: 0x28
	[CompilerGenerated]
	private bool <IsUnlocked>k__BackingField; //Field offset: 0x30

	public private string ID
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private bool IsUnlocked
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private double Progress
	{
		 get { } //Length: 8
		private set { } //Length: 36
	}

	public UnifiedAchievement(string internalID, string platformID) { }

	[CompilerGenerated]
	public string get_ID() { }

	[CompilerGenerated]
	public bool get_IsUnlocked() { }

	public double get_Progress() { }

	public void Increment(double progress, Action<CloudRequestResult`1<Boolean>> onComplete = null) { }

	public void Increment(double current, double goal, Action<CloudRequestResult`1<Boolean>> onComplete = null) { }

	private void OnIncrementCompleted(CloudRequestResult<Boolean> response, double progress, Action<CloudRequestResult`1<Boolean>> callbackAction) { }

	private void OnRevealCompleted(CloudRequestResult<Boolean> response, Action<CloudRequestResult`1<Boolean>> callbackAction) { }

	private void OnUnlockCompleted(CloudRequestResult<Boolean> response, Action<CloudRequestResult`1<Boolean>> callbackAction) { }

	private static void ReportError(string errorMessage, Action<CloudRequestResult`1<Boolean>> callbackAction) { }

	public void ResetLocalState() { }

	public void Reveal(Action<CloudRequestResult`1<Boolean>> onComplete = null) { }

	[CompilerGenerated]
	private void set_ID(string value) { }

	[CompilerGenerated]
	private void set_IsUnlocked(bool value) { }

	private void set_Progress(double value) { }

	public void Unlock(Action<CloudRequestResult`1<Boolean>> onComplete = null) { }

	public void UpdateData(bool isUnlocked, double progress, bool isHidden) { }

}


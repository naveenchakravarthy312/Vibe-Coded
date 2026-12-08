namespace CloudOnce.Internal.Utils;

public class EditorAchievementUtils : IAchievementUtils
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Func<PropertyInfo, Boolean> <>9__11_0; //Field offset: 0x8
		public static Func<PropertyInfo, IAchievementDescription> <>9__11_1; //Field offset: 0x10
		public static Func<PropertyInfo, Boolean> <>9__12_0; //Field offset: 0x18
		public static Func<PropertyInfo, IAchievement> <>9__12_1; //Field offset: 0x20

		private static <>c() { }

		public <>c() { }

		internal bool <GetTestAchievementDescriptions>b__11_0(PropertyInfo property) { }

		internal IAchievementDescription <GetTestAchievementDescriptions>b__11_1(PropertyInfo property) { }

		internal bool <GetTestAchievements>b__12_0(PropertyInfo property) { }

		internal IAchievement <GetTestAchievements>b__12_1(PropertyInfo property) { }

	}

	private class TestAchievement : IAchievement
	{
		[CompilerGenerated]
		private string <id>k__BackingField; //Field offset: 0x10
		[CompilerGenerated]
		private double <percentCompleted>k__BackingField; //Field offset: 0x18
		[CompilerGenerated]
		private bool <completed>k__BackingField; //Field offset: 0x20
		[CompilerGenerated]
		private bool <hidden>k__BackingField; //Field offset: 0x21
		[CompilerGenerated]
		private DateTime <lastReportedDate>k__BackingField; //Field offset: 0x28

		public private override bool completed
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private override bool hidden
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public override string id
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			 set { } //Length: 8
		}

		public private override DateTime lastReportedDate
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public override double percentCompleted
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			 set { } //Length: 8
		}

		public TestAchievement(PropertyInfo property) { }

		[CompilerGenerated]
		public override bool get_completed() { }

		[CompilerGenerated]
		public override bool get_hidden() { }

		[CompilerGenerated]
		public override string get_id() { }

		[CompilerGenerated]
		public override DateTime get_lastReportedDate() { }

		[CompilerGenerated]
		public override double get_percentCompleted() { }

		public override void ReportProgress(Action<Boolean> callback) { }

		[CompilerGenerated]
		private void set_completed(bool value) { }

		[CompilerGenerated]
		private void set_hidden(bool value) { }

		[CompilerGenerated]
		public override void set_id(string value) { }

		[CompilerGenerated]
		private void set_lastReportedDate(DateTime value) { }

		[CompilerGenerated]
		public override void set_percentCompleted(double value) { }

	}

	private class TestAchievementDescription : IAchievementDescription
	{
		[CompilerGenerated]
		private string <id>k__BackingField; //Field offset: 0x10
		[CompilerGenerated]
		private string <title>k__BackingField; //Field offset: 0x18
		[CompilerGenerated]
		private Texture2D <image>k__BackingField; //Field offset: 0x20
		[CompilerGenerated]
		private string <achievedDescription>k__BackingField; //Field offset: 0x28
		[CompilerGenerated]
		private string <unachievedDescription>k__BackingField; //Field offset: 0x30
		[CompilerGenerated]
		private bool <hidden>k__BackingField; //Field offset: 0x38
		[CompilerGenerated]
		private int <points>k__BackingField; //Field offset: 0x3C

		public private override string achievedDescription
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private override bool hidden
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public override string id
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			 set { } //Length: 8
		}

		public private override Texture2D image
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private override int points
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private override string title
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public private override string unachievedDescription
		{
			[CompilerGenerated]
			 get { } //Length: 8
			[CompilerGenerated]
			private set { } //Length: 8
		}

		public TestAchievementDescription(PropertyInfo property) { }

		[CompilerGenerated]
		public override string get_achievedDescription() { }

		[CompilerGenerated]
		public override bool get_hidden() { }

		[CompilerGenerated]
		public override string get_id() { }

		[CompilerGenerated]
		public override Texture2D get_image() { }

		[CompilerGenerated]
		public override int get_points() { }

		[CompilerGenerated]
		public override string get_title() { }

		[CompilerGenerated]
		public override string get_unachievedDescription() { }

		[CompilerGenerated]
		private void set_achievedDescription(string value) { }

		[CompilerGenerated]
		private void set_hidden(bool value) { }

		[CompilerGenerated]
		public override void set_id(string value) { }

		[CompilerGenerated]
		private void set_image(Texture2D value) { }

		[CompilerGenerated]
		private void set_points(int value) { }

		[CompilerGenerated]
		private void set_title(string value) { }

		[CompilerGenerated]
		private void set_unachievedDescription(string value) { }

	}

	private const string unlockAction = "unlock"; //Field offset: 0x0
	private const string revealAction = "reveal"; //Field offset: 0x0
	private const string incrementAction = "increment"; //Field offset: 0x0

	public EditorAchievementUtils() { }

	private static IAchievementDescription[] GetTestAchievementDescriptions() { }

	private static IAchievement[] GetTestAchievements() { }

	public override void Increment(string id, double progress, Action<CloudRequestResult`1<Boolean>> onComplete, string internalID = "") { }

	public override void LoadAchievementDescriptions(Action<IAchievementDescription[]> callback) { }

	public override void LoadAchievements(Action<IAchievement[]> callback) { }

	private static void OnReportCompleted(bool response, Action<CloudRequestResult`1<Boolean>> callbackAction, string action, string id, string internalID) { }

	private static void ReportError(string errorMessage, Action<CloudRequestResult`1<Boolean>> callbackAction) { }

	public override void Reveal(string id, Action<CloudRequestResult`1<Boolean>> onComplete, string internalID = "") { }

	public override void ShowOverlay() { }

	public override void Unlock(string id, Action<CloudRequestResult`1<Boolean>> onComplete, string internalID = "") { }

}


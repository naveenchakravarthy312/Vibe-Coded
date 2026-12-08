namespace CloudOnce.Internal.Providers;

public class GenericAchievementsWrapper
{
	[CompilerGenerated]
	private sealed class <>c__DisplayClass0_0
	{
		public GenericAchievementsWrapper <>4__this; //Field offset: 0x10
		public Action<CloudRequestResult`1<Boolean>> onComplete; //Field offset: 0x18

		public <>c__DisplayClass0_0() { }

		internal void <UnlockAchievement>b__0(CloudRequestResult<Boolean> response) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass1_0
	{
		public GenericAchievementsWrapper <>4__this; //Field offset: 0x10
		public Action<CloudRequestResult`1<Boolean>> onComplete; //Field offset: 0x18

		public <>c__DisplayClass1_0() { }

		internal void <RevealAchievement>b__0(CloudRequestResult<Boolean> response) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass3_0
	{
		public GenericAchievementsWrapper <>4__this; //Field offset: 0x10
		public Action<CloudRequestResult`1<Boolean>> onComplete; //Field offset: 0x18

		public <>c__DisplayClass3_0() { }

		internal void <IncrementAchievement>b__0(CloudRequestResult<Boolean> response) { }

	}


	public GenericAchievementsWrapper() { }

	public void IncrementAchievement(string achievementId, double current, double goal, Action<CloudRequestResult`1<Boolean>> onComplete = null) { }

	public void IncrementAchievement(string achievementId, double progress, Action<CloudRequestResult`1<Boolean>> onComplete) { }

	public void LoadAchievementDescriptions(Action<IAchievementDescription[]> callback) { }

	public void LoadAchievements(Action<IAchievement[]> callback) { }

	private void OnUpdateAchievementCompleted(CloudRequestResult<Boolean> response, Action<CloudRequestResult`1<Boolean>> callbackAction) { }

	public void RevealAchievement(string achievementId, Action<CloudRequestResult`1<Boolean>> onComplete = null) { }

	public void ShowOverlay() { }

	public void UnlockAchievement(string achievementId, Action<CloudRequestResult`1<Boolean>> onComplete = null) { }

}


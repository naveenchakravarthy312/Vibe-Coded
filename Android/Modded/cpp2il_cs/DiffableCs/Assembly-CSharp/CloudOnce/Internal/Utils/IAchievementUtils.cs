namespace CloudOnce.Internal.Utils;

public interface IAchievementUtils
{

	public void Increment(string id, double progress, Action<CloudRequestResult`1<Boolean>> onComplete, string internalID = "") { }

	public void LoadAchievementDescriptions(Action<IAchievementDescription[]> callback) { }

	public void LoadAchievements(Action<IAchievement[]> callback) { }

	public void Reveal(string id, Action<CloudRequestResult`1<Boolean>> onComplete, string internalID = "") { }

	public void ShowOverlay() { }

	public void Unlock(string id, Action<CloudRequestResult`1<Boolean>> onComplete, string internalID = "") { }

}


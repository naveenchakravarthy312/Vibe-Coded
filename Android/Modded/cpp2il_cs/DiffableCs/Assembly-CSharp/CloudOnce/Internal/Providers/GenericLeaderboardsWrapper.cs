namespace CloudOnce.Internal.Providers;

public class GenericLeaderboardsWrapper
{

	public GenericLeaderboardsWrapper() { }

	public void LoadScores(string leaderboardID, Action<IScore[]> callback) { }

	public void ShowOverlay(string leaderboardID = "") { }

	public void SubmitScore(string leaderboardId, long score, Action<CloudRequestResult`1<Boolean>> onComplete = null) { }

}


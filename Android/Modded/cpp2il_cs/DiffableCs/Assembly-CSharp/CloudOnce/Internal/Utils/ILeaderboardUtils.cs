namespace CloudOnce.Internal.Utils;

public interface ILeaderboardUtils
{

	public void LoadScores(string leaderboardID, Action<IScore[]> callback) { }

	public void ShowOverlay(string id = "", string internalID = "") { }

	public void SubmitScore(string id, long score, Action<CloudRequestResult`1<Boolean>> onComplete, string internalID = "") { }

}


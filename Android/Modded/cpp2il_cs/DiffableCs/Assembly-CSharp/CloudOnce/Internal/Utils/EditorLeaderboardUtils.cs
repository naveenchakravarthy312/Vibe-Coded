namespace CloudOnce.Internal.Utils;

public class EditorLeaderboardUtils : ILeaderboardUtils
{

	public EditorLeaderboardUtils() { }

	public override void LoadScores(string leaderboardID, Action<IScore[]> callback) { }

	private static void ReportError(string errorMessage, Action<CloudRequestResult`1<Boolean>> callbackAction) { }

	public override void ShowOverlay(string id = "", string internalID = "") { }

	public override void SubmitScore(string id, long score, Action<CloudRequestResult`1<Boolean>> onComplete, string internalID = "") { }

}


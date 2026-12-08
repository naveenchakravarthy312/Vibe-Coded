namespace GooglePlayGames.Android;

internal class AndroidJavaConverter
{

	public AndroidJavaConverter() { }

	internal static IUserProfile[] playersBufferToArray(AndroidJavaObject playersBuffer) { }

	internal static DateTime ToDateTime(long milliseconds) { }

	internal static FriendsListVisibilityStatus ToFriendsListVisibilityStatus(int playerListVisibility) { }

	internal static AndroidJavaObject ToJavaStringList(List<String> list) { }

	internal static int ToLeaderboardVariantCollection(LeaderboardCollection collection) { }

	internal static int ToLeaderboardVariantTimeSpan(LeaderboardTimeSpan span) { }

	internal static int ToPageDirection(ScorePageDirection direction) { }

	internal static Player ToPlayer(AndroidJavaObject player) { }

	internal static PlayerProfile ToPlayerProfile(AndroidJavaObject player) { }

	internal static List<String> ToStringList(AndroidJavaObject stringList) { }

}


namespace Firebase.Firestore.Internal;

internal static class Preconditions
{

	internal static void CheckArgument(bool condition, string paramName, string message) { }

	internal static T CheckNotNull(T argument, string paramName) { }

	internal static string CheckNotNullOrEmpty(string argument, string paramName) { }

	public static void CheckState(bool condition, string message) { }

	public static void CheckState(bool condition, string format, T arg0) { }

	public static void CheckState(bool condition, string format, T1 arg0, T2 arg1) { }

	public static void CheckState(bool condition, string format, T1 arg0, T2 arg1, T3 arg2) { }

}


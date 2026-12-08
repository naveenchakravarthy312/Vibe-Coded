namespace Firebase.Auth;

internal sealed class AuthUtil
{

	public AuthUtil() { }

	internal static IntPtr CreateAuthStateListener(FirebaseAuth auth, StateChangedDelegate state_changed_delegate) { }

	internal static IntPtr CreateIdTokenListener(FirebaseAuth auth, StateChangedDelegate state_changed_delegate) { }

	internal static void DestroyAuthStateListener(FirebaseAuth auth, IntPtr listener) { }

	internal static void DestroyIdTokenListener(FirebaseAuth auth, IntPtr listener) { }

	public static void ExportFix() { }

}


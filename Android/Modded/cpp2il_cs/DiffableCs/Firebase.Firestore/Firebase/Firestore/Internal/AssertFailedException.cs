namespace Firebase.Firestore.Internal;

internal class AssertFailedException : Exception
{

	public AssertFailedException() { }

	public AssertFailedException(string message) { }

	public AssertFailedException(string message, Exception inner) { }

}


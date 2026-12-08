namespace Firebase.Firestore;

public sealed class FirestoreException : Exception
{
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private FirestoreError <ErrorCode>k__BackingField; //Field offset: 0x8C

	public private FirestoreError ErrorCode
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public FirestoreException(FirestoreError errorCode) { }

	public FirestoreException(FirestoreError errorCode, string message) { }

	internal FirestoreException(FirestoreError errorCode, Exception exception, string message) { }

	internal FirestoreException(int errorCode, string message) { }

	[CompilerGenerated]
	public FirestoreError get_ErrorCode() { }

	[CompilerGenerated]
	private void set_ErrorCode(FirestoreError value) { }

}


namespace Firebase;

public sealed class FirebaseException : Exception
{
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private int <ErrorCode>k__BackingField; //Field offset: 0x8C

	public private int ErrorCode
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public FirebaseException() { }

	public FirebaseException(int errorCode) { }

	public FirebaseException(int errorCode, string message) { }

	public FirebaseException(int errorCode, string message, Exception inner) { }

	[CompilerGenerated]
	public int get_ErrorCode() { }

	[CompilerGenerated]
	private void set_ErrorCode(int value) { }

}


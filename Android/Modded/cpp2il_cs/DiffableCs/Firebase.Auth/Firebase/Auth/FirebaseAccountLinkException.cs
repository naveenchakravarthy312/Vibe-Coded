namespace Firebase.Auth;

public sealed class FirebaseAccountLinkException : Exception
{
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private int <ErrorCode>k__BackingField; //Field offset: 0x8C
	private AuthResult result; //Field offset: 0x90

	public private int ErrorCode
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public AdditionalUserInfo UserInfo
	{
		 get { } //Length: 16
	}

	public FirebaseAccountLinkException(int errorCode, string message, AuthResult authResult) { }

	[CompilerGenerated]
	public int get_ErrorCode() { }

	public AdditionalUserInfo get_UserInfo() { }

	[CompilerGenerated]
	private void set_ErrorCode(int value) { }

}


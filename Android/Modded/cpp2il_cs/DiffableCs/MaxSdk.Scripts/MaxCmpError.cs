//Type is in global namespace

public class MaxCmpError
{
	internal enum ErrorCode
	{
		Unspecified = -1,
		IntegrationError = 1,
		FormUnavailable = 2,
		FormNotRequired = 3,
	}

	[CompilerGenerated]
	private ErrorCode <Code>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	private string <Message>k__BackingField; //Field offset: 0x18
	[CompilerGenerated]
	private int <CmpCode>k__BackingField; //Field offset: 0x20
	[CompilerGenerated]
	private string <CmpMessage>k__BackingField; //Field offset: 0x28

	public private int CmpCode
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private string CmpMessage
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private ErrorCode Code
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public private string Message
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	private MaxCmpError() { }

	public static MaxCmpError Create(IDictionary<String, Object> error) { }

	[CompilerGenerated]
	public int get_CmpCode() { }

	[CompilerGenerated]
	public string get_CmpMessage() { }

	[CompilerGenerated]
	public ErrorCode get_Code() { }

	[CompilerGenerated]
	public string get_Message() { }

	private static ErrorCode GetCode(int code) { }

	[CompilerGenerated]
	private void set_CmpCode(int value) { }

	[CompilerGenerated]
	private void set_CmpMessage(string value) { }

	[CompilerGenerated]
	private void set_Code(ErrorCode value) { }

	[CompilerGenerated]
	private void set_Message(string value) { }

}


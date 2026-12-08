namespace AppLovinMax.Internal;

public class WebResponse
{
	[CompilerGenerated]
	private readonly bool <IsSuccess>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	private readonly string <ResponseMessage>k__BackingField; //Field offset: 0x18
	[CompilerGenerated]
	private readonly string <ErrorMessage>k__BackingField; //Field offset: 0x20

	public string ErrorMessage
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public bool IsSuccess
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public string ResponseMessage
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	public WebResponse(UnityWebRequest request) { }

	[CompilerGenerated]
	public string get_ErrorMessage() { }

	[CompilerGenerated]
	public bool get_IsSuccess() { }

	[CompilerGenerated]
	public string get_ResponseMessage() { }

}


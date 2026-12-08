namespace CloudOnce;

public class CloudRequestResult
{
	[CompilerGenerated]
	private string <Error>k__BackingField; //Field offset: 0x0
	[CompilerGenerated]
	private T <Result>k__BackingField; //Field offset: 0x0

	public private string Error
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public bool HasError
	{
		 get { } //Length: 32
	}

	public private T Result
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public CloudRequestResult`1(T result) { }

	public CloudRequestResult`1(T result, string error) { }

	[CompilerGenerated]
	public string get_Error() { }

	public bool get_HasError() { }

	[CompilerGenerated]
	public T get_Result() { }

	[CompilerGenerated]
	private void set_Error(string value) { }

	[CompilerGenerated]
	private void set_Result(T value) { }

}


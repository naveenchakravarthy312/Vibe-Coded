namespace Firebase;

public sealed class InitializationException : Exception
{
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private InitResult <InitResult>k__BackingField; //Field offset: 0x8C

	public private InitResult InitResult
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		private set { } //Length: 8
	}

	public InitializationException(InitResult result) { }

	public InitializationException(InitResult result, string message) { }

	public InitializationException(InitResult result, string message, Exception inner) { }

	[CompilerGenerated]
	public InitResult get_InitResult() { }

	[CompilerGenerated]
	private void set_InitResult(InitResult value) { }

}


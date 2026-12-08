namespace Firebase.Auth;

public sealed class PhoneAuthOptions : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	private bool swigCMemOwn; //Field offset: 0x20

	public ForceResendingToken ForceResendingToken
	{
		 get { } //Length: 264
		 set { } //Length: 236
	}

	public string PhoneNumber
	{
		 get { } //Length: 212
		 set { } //Length: 216
	}

	public uint TimeoutInMilliseconds
	{
		 get { } //Length: 212
		 set { } //Length: 216
	}

	internal PhoneAuthOptions(IntPtr cPtr, bool cMemoryOwn) { }

	public PhoneAuthOptions() { }

	public override void Dispose() { }

	public void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public ForceResendingToken get_ForceResendingToken() { }

	public string get_PhoneNumber() { }

	public uint get_TimeoutInMilliseconds() { }

	internal static HandleRef getCPtr(PhoneAuthOptions obj) { }

	public void set_ForceResendingToken(ForceResendingToken value) { }

	public void set_PhoneNumber(string value) { }

	public void set_TimeoutInMilliseconds(uint value) { }

	internal static HandleRef swigRelease(PhoneAuthOptions obj) { }

}


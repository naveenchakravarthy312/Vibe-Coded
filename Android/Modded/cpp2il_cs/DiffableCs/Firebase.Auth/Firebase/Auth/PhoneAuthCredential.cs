namespace Firebase.Auth;

public sealed class PhoneAuthCredential : Credential
{
	private HandleRef swigCPtr; //Field offset: 0x28

	public string SmsCode
	{
		 get { } //Length: 4
	}

	internal string SmsCodeInternal
	{
		internal get { } //Length: 212
	}

	internal PhoneAuthCredential(IntPtr cPtr, bool cMemoryOwn) { }

	public PhoneAuthCredential() { }

	public PhoneAuthCredential(PhoneAuthCredential rhs) { }

	public virtual void Dispose(bool disposing) { }

	public string get_SmsCode() { }

	internal string get_SmsCodeInternal() { }

	internal static HandleRef getCPtr(PhoneAuthCredential obj) { }

	internal static HandleRef swigRelease(PhoneAuthCredential obj) { }

}


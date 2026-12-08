namespace Firebase.Auth;

public class UserInfoInterface : IUserInfo, IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public override string DisplayName
	{
		 get { } //Length: 212
	}

	public override string Email
	{
		 get { } //Length: 212
	}

	public string PhoneNumber
	{
		 get { } //Length: 4
	}

	internal string PhoneNumberInternal
	{
		internal get { } //Length: 212
	}

	public override Uri PhotoUrl
	{
		 get { } //Length: 104
	}

	internal string PhotoUrlInternal
	{
		internal get { } //Length: 212
	}

	public override string ProviderId
	{
		 get { } //Length: 212
	}

	public override string UserId
	{
		 get { } //Length: 212
	}

	internal UserInfoInterface(IntPtr cPtr, bool cMemoryOwn) { }

	public UserInfoInterface() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public override string get_DisplayName() { }

	public override string get_Email() { }

	public string get_PhoneNumber() { }

	internal string get_PhoneNumberInternal() { }

	public override Uri get_PhotoUrl() { }

	internal string get_PhotoUrlInternal() { }

	public override string get_ProviderId() { }

	public override string get_UserId() { }

	internal static HandleRef getCPtr(UserInfoInterface obj) { }

	internal static HandleRef swigRelease(UserInfoInterface obj) { }

}


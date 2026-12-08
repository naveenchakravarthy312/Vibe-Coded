namespace Firebase.Auth;

public sealed class UserProfile : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	private bool swigCMemOwn; //Field offset: 0x20

	public string DisplayName
	{
		 get { } //Length: 212
		 set { } //Length: 248
	}

	public Uri PhotoUrl
	{
		 get { } //Length: 104
		 set { } //Length: 112
	}

	internal string PhotoUrlInternal
	{
		internal get { } //Length: 212
		internal set { } //Length: 248
	}

	internal UserProfile(IntPtr cPtr, bool cMemoryOwn) { }

	public UserProfile() { }

	public override void Dispose() { }

	public void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public string get_DisplayName() { }

	public Uri get_PhotoUrl() { }

	internal string get_PhotoUrlInternal() { }

	internal static HandleRef getCPtr(UserProfile obj) { }

	public void set_DisplayName(string value) { }

	public void set_PhotoUrl(Uri value) { }

	internal void set_PhotoUrlInternal(string value) { }

	internal static HandleRef swigRelease(UserProfile obj) { }

}


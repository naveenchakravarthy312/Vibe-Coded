namespace Firebase.Auth;

public class UserMetadata : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public ulong CreationTimestamp
	{
		 get { } //Length: 212
	}

	public ulong LastSignInTimestamp
	{
		 get { } //Length: 212
	}

	internal UserMetadata(IntPtr cPtr, bool cMemoryOwn) { }

	public UserMetadata() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public ulong get_CreationTimestamp() { }

	public ulong get_LastSignInTimestamp() { }

	internal static HandleRef getCPtr(UserMetadata obj) { }

	internal static HandleRef swigRelease(UserMetadata obj) { }

}


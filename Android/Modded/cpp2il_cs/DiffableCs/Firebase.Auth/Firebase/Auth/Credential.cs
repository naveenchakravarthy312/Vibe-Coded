namespace Firebase.Auth;

public class Credential : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public string Provider
	{
		 get { } //Length: 212
	}

	internal Credential(IntPtr cPtr, bool cMemoryOwn) { }

	public Credential() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public string get_Provider() { }

	internal static HandleRef getCPtr(Credential obj) { }

	public bool IsValid() { }

	internal static HandleRef swigRelease(Credential obj) { }

}


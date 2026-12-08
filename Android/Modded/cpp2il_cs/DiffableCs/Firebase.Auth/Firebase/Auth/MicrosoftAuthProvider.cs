namespace Firebase.Auth;

public class MicrosoftAuthProvider : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public static string ProviderId
	{
		 get { } //Length: 196
	}

	internal MicrosoftAuthProvider(IntPtr cPtr, bool cMemoryOwn) { }

	public MicrosoftAuthProvider() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public static string get_ProviderId() { }

	internal static HandleRef getCPtr(MicrosoftAuthProvider obj) { }

	internal static HandleRef swigRelease(MicrosoftAuthProvider obj) { }

}


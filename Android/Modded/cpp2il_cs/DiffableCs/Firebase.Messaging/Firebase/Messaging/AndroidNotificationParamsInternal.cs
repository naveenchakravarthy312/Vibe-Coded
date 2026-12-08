namespace Firebase.Messaging;

internal class AndroidNotificationParamsInternal : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public string channel_id
	{
		 get { } //Length: 208
	}

	internal AndroidNotificationParamsInternal(IntPtr cPtr, bool cMemoryOwn) { }

	internal AndroidNotificationParamsInternal() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public string get_channel_id() { }

	internal static HandleRef getCPtr(AndroidNotificationParamsInternal obj) { }

	internal static HandleRef swigRelease(AndroidNotificationParamsInternal obj) { }

}


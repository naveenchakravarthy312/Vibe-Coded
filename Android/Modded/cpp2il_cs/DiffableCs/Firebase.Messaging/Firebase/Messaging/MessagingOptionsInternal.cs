namespace Firebase.Messaging;

internal class MessagingOptionsInternal : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public bool suppress_notification_permission_prompt
	{
		 get { } //Length: 208
		 set { } //Length: 212
	}

	internal MessagingOptionsInternal(IntPtr cPtr, bool cMemoryOwn) { }

	internal MessagingOptionsInternal() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public bool get_suppress_notification_permission_prompt() { }

	internal static HandleRef getCPtr(MessagingOptionsInternal obj) { }

	public void set_suppress_notification_permission_prompt(bool value) { }

	internal static HandleRef swigRelease(MessagingOptionsInternal obj) { }

}


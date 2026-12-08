namespace Firebase.Messaging;

internal class FirebaseMessageInternal : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public string collapse_key
	{
		 get { } //Length: 208
	}

	public IDictionary<String, String> data
	{
		 get { } //Length: 264
	}

	public string error
	{
		 get { } //Length: 208
	}

	public string error_description
	{
		 get { } //Length: 208
	}

	public string from
	{
		 get { } //Length: 208
	}

	public string link
	{
		 get { } //Length: 208
	}

	public string message_id
	{
		 get { } //Length: 208
	}

	public string message_type
	{
		 get { } //Length: 208
	}

	internal FirebaseNotificationInternal notification
	{
		internal get { } //Length: 260
	}

	public bool notification_opened
	{
		 get { } //Length: 208
	}

	public string original_priority
	{
		 get { } //Length: 208
	}

	public string priority
	{
		 get { } //Length: 208
	}

	public CharVector raw_data
	{
		 get { } //Length: 264
	}

	public long sent_time
	{
		 get { } //Length: 208
	}

	public int time_to_live
	{
		 get { } //Length: 208
	}

	public string to
	{
		 get { } //Length: 208
	}

	internal FirebaseMessageInternal(IntPtr cPtr, bool cMemoryOwn) { }

	internal FirebaseMessageInternal() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public string get_collapse_key() { }

	public IDictionary<String, String> get_data() { }

	public string get_error() { }

	public string get_error_description() { }

	public string get_from() { }

	public string get_link() { }

	public string get_message_id() { }

	public string get_message_type() { }

	internal FirebaseNotificationInternal get_notification() { }

	public bool get_notification_opened() { }

	public string get_original_priority() { }

	public string get_priority() { }

	public CharVector get_raw_data() { }

	public long get_sent_time() { }

	public int get_time_to_live() { }

	public string get_to() { }

	internal static HandleRef getCPtr(FirebaseMessageInternal obj) { }

	internal static HandleRef swigRelease(FirebaseMessageInternal obj) { }

}


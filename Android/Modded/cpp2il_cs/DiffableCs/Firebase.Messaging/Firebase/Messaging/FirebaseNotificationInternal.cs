namespace Firebase.Messaging;

internal class FirebaseNotificationInternal : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal AndroidNotificationParamsInternal android
	{
		internal get { } //Length: 260
	}

	public string badge
	{
		 get { } //Length: 208
	}

	public string body
	{
		 get { } //Length: 208
	}

	public IEnumerable<String> body_loc_args
	{
		 get { } //Length: 264
	}

	public string body_loc_key
	{
		 get { } //Length: 208
	}

	public string click_action
	{
		 get { } //Length: 208
	}

	public string color
	{
		 get { } //Length: 208
	}

	public string icon
	{
		 get { } //Length: 208
	}

	public string sound
	{
		 get { } //Length: 208
	}

	public string tag
	{
		 get { } //Length: 208
	}

	public string title
	{
		 get { } //Length: 208
	}

	public IEnumerable<String> title_loc_args
	{
		 get { } //Length: 264
	}

	public string title_loc_key
	{
		 get { } //Length: 208
	}

	internal FirebaseNotificationInternal(IntPtr cPtr, bool cMemoryOwn) { }

	internal FirebaseNotificationInternal() { }

	public override void Dispose(bool disposing) { }

	public override void Dispose() { }

	protected virtual void Finalize() { }

	internal AndroidNotificationParamsInternal get_android() { }

	public string get_badge() { }

	public string get_body() { }

	public IEnumerable<String> get_body_loc_args() { }

	public string get_body_loc_key() { }

	public string get_click_action() { }

	public string get_color() { }

	public string get_icon() { }

	public string get_sound() { }

	public string get_tag() { }

	public string get_title() { }

	public IEnumerable<String> get_title_loc_args() { }

	public string get_title_loc_key() { }

	internal static HandleRef getCPtr(FirebaseNotificationInternal obj) { }

	internal static HandleRef swigRelease(FirebaseNotificationInternal obj) { }

}


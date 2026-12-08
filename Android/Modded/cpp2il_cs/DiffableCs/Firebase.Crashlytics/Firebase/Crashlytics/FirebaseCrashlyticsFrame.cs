namespace Firebase.Crashlytics;

public class FirebaseCrashlyticsFrame : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	public string fileName
	{
		 get { } //Length: 208
		 set { } //Length: 212
	}

	public string library
	{
		 get { } //Length: 208
		 set { } //Length: 212
	}

	public string lineNumber
	{
		 get { } //Length: 208
		 set { } //Length: 212
	}

	public string symbol
	{
		 get { } //Length: 208
		 set { } //Length: 212
	}

	internal FirebaseCrashlyticsFrame(IntPtr cPtr, bool cMemoryOwn) { }

	public FirebaseCrashlyticsFrame() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	protected virtual void Finalize() { }

	public string get_fileName() { }

	public string get_library() { }

	public string get_lineNumber() { }

	public string get_symbol() { }

	internal static HandleRef getCPtr(FirebaseCrashlyticsFrame obj) { }

	public void set_fileName(string value) { }

	public void set_library(string value) { }

	public void set_lineNumber(string value) { }

	public void set_symbol(string value) { }

	internal static HandleRef swigRelease(FirebaseCrashlyticsFrame obj) { }

}


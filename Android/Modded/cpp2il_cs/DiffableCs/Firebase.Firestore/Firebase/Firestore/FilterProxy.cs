namespace Firebase.Firestore;

internal class FilterProxy : IDisposable
{
	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal FilterProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public static FilterProxy ArrayContains(string field, FieldValueProxy value) { }

	public static FilterProxy ArrayContains(FieldPathProxy field, FieldValueProxy value) { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	public static FilterProxy EqualTo(string field, FieldValueProxy value) { }

	public static FilterProxy EqualTo(FieldPathProxy field, FieldValueProxy value) { }

	protected virtual void Finalize() { }

	internal static HandleRef getCPtr(FilterProxy obj) { }

	public static FilterProxy GreaterThan(FieldPathProxy field, FieldValueProxy value) { }

	public static FilterProxy GreaterThan(string field, FieldValueProxy value) { }

	public static FilterProxy GreaterThanOrEqualTo(FieldPathProxy field, FieldValueProxy value) { }

	public static FilterProxy GreaterThanOrEqualTo(string field, FieldValueProxy value) { }

	public static FilterProxy LessThan(string field, FieldValueProxy value) { }

	public static FilterProxy LessThan(FieldPathProxy field, FieldValueProxy value) { }

	public static FilterProxy LessThanOrEqualTo(string field, FieldValueProxy value) { }

	public static FilterProxy LessThanOrEqualTo(FieldPathProxy field, FieldValueProxy value) { }

	public static FilterProxy NotEqualTo(string field, FieldValueProxy value) { }

	public static FilterProxy NotEqualTo(FieldPathProxy field, FieldValueProxy value) { }

	internal static HandleRef swigRelease(FilterProxy obj) { }

}


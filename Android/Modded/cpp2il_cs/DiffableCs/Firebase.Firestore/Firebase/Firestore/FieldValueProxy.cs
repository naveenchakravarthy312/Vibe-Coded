namespace Firebase.Firestore;

internal class FieldValueProxy : IDisposable
{
	internal enum Type
	{
		Null = 0,
		Boolean = 1,
		Integer = 2,
		Double = 3,
		Timestamp = 4,
		String = 5,
		Blob = 6,
		Reference = 7,
		GeoPoint = 8,
		Array = 9,
		Map = 10,
		Delete = 11,
		ServerTimestamp = 12,
		ArrayUnion = 13,
		ArrayRemove = 14,
		IncrementInteger = 15,
		IncrementDouble = 16,
	}

	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal FieldValueProxy(IntPtr cPtr, bool cMemoryOwn) { }

	public static FieldValueProxy Blob(SWIGTYPE_p_unsigned_char value, uint size) { }

	public uint blob_size() { }

	public SWIGTYPE_p_unsigned_char blob_value() { }

	public static FieldValueProxy Boolean(bool value) { }

	public bool boolean_value() { }

	public static FieldValueProxy Delete() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	public static FieldValueProxy Double(double value) { }

	public double double_value() { }

	public static FieldValueProxy DoubleIncrement(double byValue) { }

	protected virtual void Finalize() { }

	public GeoPointProxy geo_point_value() { }

	public static FieldValueProxy GeoPoint(GeoPointProxy value) { }

	internal static HandleRef getCPtr(FieldValueProxy obj) { }

	public static FieldValueProxy Integer(long value) { }

	public long integer_value() { }

	public static FieldValueProxy IntegerIncrement(long byValue) { }

	public bool is_array() { }

	public bool is_map() { }

	public bool is_null() { }

	public bool is_valid() { }

	public static FieldValueProxy Null() { }

	public static FieldValueProxy Reference(DocumentReferenceProxy value) { }

	public DocumentReferenceProxy reference_value() { }

	public static FieldValueProxy ServerTimestamp() { }

	public static FieldValueProxy String(string value) { }

	public string string_value() { }

	internal static HandleRef swigRelease(FieldValueProxy obj) { }

	public static FieldValueProxy Timestamp(TimestampProxy value) { }

	public TimestampProxy timestamp_value() { }

	public Type type() { }

}


namespace Firebase;

internal class Variant : IDisposable
{
	internal enum Type
	{
		Null = 0,
		Int64 = 1,
		Double = 2,
		Bool = 3,
		StaticString = 4,
		MutableString = 5,
		Vector = 6,
		Map = 7,
		StaticBlob = 8,
		MutableBlob = 9,
	}

	private HandleRef swigCPtr; //Field offset: 0x10
	protected bool swigCMemOwn; //Field offset: 0x20

	internal Variant(IntPtr cPtr, bool cMemoryOwn) { }

	public Variant AsString() { }

	public Byte[] blob_as_bytes() { }

	public uint blob_size() { }

	public bool bool_value() { }

	public override void Dispose() { }

	public override void Dispose(bool disposing) { }

	public double double_value() { }

	public static Variant EmptyMap() { }

	public static Variant EmptyMutableBlob(uint sizeBytes) { }

	public static Variant EmptyVector() { }

	protected virtual void Finalize() { }

	public static Variant FromBlob(Byte[] blob) { }

	public static Variant FromBool(bool value) { }

	public static Variant FromDouble(double value) { }

	public static Variant FromInt64(long value) { }

	public static Variant FromObject(object o) { }

	public static Variant FromString(string value) { }

	internal static HandleRef getCPtr(Variant obj) { }

	public long int64_value() { }

	public bool is_fundamental_type() { }

	public bool is_string() { }

	public VariantVariantMap map() { }

	public static Variant Null() { }

	public string string_value() { }

	internal static HandleRef swigRelease(Variant obj) { }

	public Type type() { }

	public IntPtr untyped_mutable_blob_data() { }

	public VariantList vector() { }

}


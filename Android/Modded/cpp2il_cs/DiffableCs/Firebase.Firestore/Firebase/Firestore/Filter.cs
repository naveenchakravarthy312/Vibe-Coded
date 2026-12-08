namespace Firebase.Firestore;

public sealed class Filter
{
	private readonly FilterProxy _proxy; //Field offset: 0x10

	internal FilterProxy Proxy
	{
		internal get { } //Length: 8
	}

	private Filter(FilterProxy proxy) { }

	public static Filter And(Filter[] filters) { }

	public static Filter ArrayContains(string fieldPath, object value) { }

	public static Filter ArrayContains(FieldPath fieldPath, object value) { }

	public static Filter ArrayContainsAny(string fieldPath, IEnumerable<Object> values) { }

	public static Filter ArrayContainsAny(FieldPath fieldPath, IEnumerable<Object> values) { }

	public static Filter EqualTo(string fieldPath, object value) { }

	public static Filter EqualTo(FieldPath fieldPath, object value) { }

	internal FilterProxy get_Proxy() { }

	public static Filter GreaterThan(string fieldPath, object value) { }

	public static Filter GreaterThan(FieldPath fieldPath, object value) { }

	public static Filter GreaterThanOrEqualTo(FieldPath fieldPath, object value) { }

	public static Filter GreaterThanOrEqualTo(string fieldPath, object value) { }

	public static Filter In(string fieldPath, IEnumerable<Object> values) { }

	public static Filter In(FieldPath fieldPath, IEnumerable<Object> values) { }

	public static Filter LessThan(string fieldPath, object value) { }

	public static Filter LessThan(FieldPath fieldPath, object value) { }

	public static Filter LessThanOrEqualTo(string fieldPath, object value) { }

	public static Filter LessThanOrEqualTo(FieldPath fieldPath, object value) { }

	public static Filter NotEqualTo(FieldPath fieldPath, object value) { }

	public static Filter NotEqualTo(string fieldPath, object value) { }

	public static Filter NotIn(string fieldPath, IEnumerable<Object> values) { }

	public static Filter NotIn(FieldPath fieldPath, IEnumerable<Object> values) { }

	public static Filter Or(Filter[] filters) { }

}


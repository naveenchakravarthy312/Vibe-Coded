namespace Firebase.Firestore;

public struct Timestamp : IEquatable<Timestamp>, IComparable, IComparable<Timestamp>
{
	private static readonly DateTime s_unixEpoch; //Field offset: 0x0
	internal const long MinSeconds = -62135596800; //Field offset: 0x0
	internal const long MaxSeconds = 253402300799; //Field offset: 0x0
	private const long BclSecondsAtUnixEpoch = 62135596800; //Field offset: 0x0
	private const int NanosecondsPerTick = 100; //Field offset: 0x0
	private readonly long _seconds; //Field offset: 0x0
	private readonly int _nanoseconds; //Field offset: 0x8

	private static Timestamp() { }

	internal Timestamp(long seconds, int nanoseconds) { }

	public override int CompareTo(Timestamp other) { }

	public override int CompareTo(object obj) { }

	internal static Timestamp ConvertFromProxy(TimestampProxy obj) { }

	internal TimestampProxy ConvertToProxy() { }

	public virtual bool Equals(object obj) { }

	public override bool Equals(Timestamp other) { }

	public static Timestamp FromDateTime(DateTime dateTime) { }

	public static Timestamp FromDateTimeOffset(DateTimeOffset dateTimeOffset) { }

	public static Timestamp GetCurrentTimestamp() { }

	public virtual int GetHashCode() { }

	public static bool op_Equality(Timestamp lhs, Timestamp rhs) { }

	public static bool op_GreaterThan(Timestamp lhs, Timestamp rhs) { }

	public static bool op_GreaterThanOrEqual(Timestamp lhs, Timestamp rhs) { }

	public static bool op_Inequality(Timestamp lhs, Timestamp rhs) { }

	public static bool op_LessThan(Timestamp lhs, Timestamp rhs) { }

	public static bool op_LessThanOrEqual(Timestamp lhs, Timestamp rhs) { }

	public DateTime ToDateTime() { }

	public DateTimeOffset ToDateTimeOffset() { }

	public virtual string ToString() { }

}


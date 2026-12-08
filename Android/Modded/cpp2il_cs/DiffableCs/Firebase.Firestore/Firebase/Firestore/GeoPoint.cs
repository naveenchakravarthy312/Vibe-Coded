namespace Firebase.Firestore;

public struct GeoPoint : IEquatable<GeoPoint>
{
	private readonly double _latitude; //Field offset: 0x0
	private readonly double _longitude; //Field offset: 0x8

	public double Latitude
	{
		 get { } //Length: 8
	}

	public double Longitude
	{
		 get { } //Length: 8
	}

	public GeoPoint(double latitude, double longitude) { }

	internal static GeoPoint ConvertFromProxy(GeoPointProxy obj) { }

	internal GeoPointProxy ConvertToProxy() { }

	public virtual bool Equals(object obj) { }

	public override bool Equals(GeoPoint other) { }

	public double get_Latitude() { }

	public double get_Longitude() { }

	public virtual int GetHashCode() { }

	public static bool op_Equality(GeoPoint lhs, GeoPoint rhs) { }

	public static bool op_Inequality(GeoPoint lhs, GeoPoint rhs) { }

	public virtual string ToString() { }

}


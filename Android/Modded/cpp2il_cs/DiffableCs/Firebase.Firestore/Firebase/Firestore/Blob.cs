namespace Firebase.Firestore;

[DefaultMember("Item")]
public struct Blob : IEquatable<Blob>
{
	private readonly Byte[] _bytes; //Field offset: 0x0
	private int _hash; //Field offset: 0x8

	public byte Item
	{
		 get { } //Length: 48
	}

	public int Length
	{
		 get { } //Length: 24
	}

	private Blob(Byte[] bytes) { }

	public static Blob CopyFrom(Byte[] bytes) { }

	public virtual bool Equals(object obj) { }

	public override bool Equals(Blob other) { }

	public byte get_Item(int index) { }

	public int get_Length() { }

	public virtual int GetHashCode() { }

	public static bool op_Equality(Blob lhs, Blob rhs) { }

	public static bool op_Inequality(Blob lhs, Blob rhs) { }

	public Byte[] ToBytes() { }

	public virtual string ToString() { }

}


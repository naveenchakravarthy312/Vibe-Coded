namespace Firebase.Firestore;

public sealed class FirestoreEnumNameConverter : FirestoreConverter<T>
{
	private static readonly Dictionary<String, T> s_nameToValueMap; //Field offset: 0x0
	private static readonly Dictionary<T, String> s_valueToNameMap; //Field offset: 0x0

	private static FirestoreEnumNameConverter`1() { }

	public FirestoreEnumNameConverter`1() { }

	public virtual T FromFirestore(object value) { }

	public virtual object ToFirestore(T value) { }

}


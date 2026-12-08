namespace Firebase.Firestore;

public abstract class FirestoreConverter
{

	public FirestoreConverter`1() { }

	public abstract T FromFirestore(object value) { }

	public abstract object ToFirestore(T value) { }

}


namespace Firebase.Firestore;

internal sealed class DeserializationContext
{
	internal readonly DocumentSnapshot Snapshot; //Field offset: 0x10

	internal DocumentReference DocumentReference
	{
		internal get { } //Length: 20
	}

	internal FirebaseFirestore Firestore
	{
		internal get { } //Length: 36
	}

	internal DeserializationContext(DocumentSnapshot snapshot) { }

	internal DocumentReference get_DocumentReference() { }

	internal FirebaseFirestore get_Firestore() { }

	internal IFirestoreInternalConverter GetConverter(Type targetType) { }

}


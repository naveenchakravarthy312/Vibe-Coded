namespace Firebase.Firestore;

internal sealed class ConverterRegistry : IEnumerable
{
	private readonly List<Object> _converterList; //Field offset: 0x10
	private readonly Dictionary<Type, IFirestoreInternalConverter> _converters; //Field offset: 0x18

	public ConverterRegistry() { }

	public void Add(FirestoreConverter<T> converter) { }

	private override IEnumerator System.Collections.IEnumerable.GetEnumerator() { }

	internal IDictionary<Type, IFirestoreInternalConverter> ToConverterDictionary() { }

}


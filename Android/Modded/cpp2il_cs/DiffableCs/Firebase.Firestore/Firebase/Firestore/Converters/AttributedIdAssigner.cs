namespace Firebase.Firestore.Converters;

internal sealed class AttributedIdAssigner
{
	private static readonly Dictionary<Type, AttributedIdAssigner> s_assigners; //Field offset: 0x0
	private readonly List<PropertyInfo> _idProperties; //Field offset: 0x10
	private readonly List<PropertyInfo> _referenceProperties; //Field offset: 0x18

	private static AttributedIdAssigner() { }

	private AttributedIdAssigner(List<PropertyInfo> idProperties, List<PropertyInfo> referenceProperties) { }

	private void AssignId(object value, DocumentReference reference) { }

	internal static void MaybeAssignId(object value, DocumentReference reference) { }

	private static AttributedIdAssigner MaybeCreateAssigner(Type type) { }

}


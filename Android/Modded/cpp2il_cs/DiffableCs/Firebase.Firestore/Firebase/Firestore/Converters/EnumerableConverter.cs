namespace Firebase.Firestore.Converters;

internal sealed class EnumerableConverter : EnumerableConverterBase
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Func<Type, Boolean> <>9__1_0; //Field offset: 0x8

		private static <>c() { }

		public <>c() { }

		internal bool <.ctor>b__1_0(Type iface) { }

	}

	private readonly Type _elementType; //Field offset: 0x18

	internal EnumerableConverter(Type targetType) { }

	protected virtual object DeserializeArray(DeserializationContext context, FieldValueProxy arrayValue) { }

}


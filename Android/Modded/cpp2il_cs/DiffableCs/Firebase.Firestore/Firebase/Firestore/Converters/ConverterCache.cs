namespace Firebase.Firestore.Converters;

internal static class ConverterCache
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Func<Type, Boolean> <>9__6_0; //Field offset: 0x8

		private static <>c() { }

		public <>c() { }

		internal bool <TryGetStringDictionaryValueType>b__6_0(Type t) { }

	}

	private static readonly Dictionary<Type, IFirestoreInternalConverter> s_converters; //Field offset: 0x0
	private static readonly MethodInfo s_createDictionaryConverter; //Field offset: 0x8

	private static ConverterCache() { }

	private static IFirestoreInternalConverter CreateConverter(Type targetType) { }

	private static IFirestoreInternalConverter CreateDictionaryConverter(Type targetType) { }

	internal static IFirestoreInternalConverter GetConverter(Type targetType) { }

	internal static void InitializeConverterCache() { }

	private static Type MapInterfaceToDictionaryValueTypeArgument(Type iface) { }

	internal static bool TryGetStringDictionaryValueType(Type type, out Type elementType) { }

}


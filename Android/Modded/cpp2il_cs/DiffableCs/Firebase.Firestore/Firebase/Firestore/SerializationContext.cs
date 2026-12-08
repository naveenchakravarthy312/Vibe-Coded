namespace Firebase.Firestore;

internal sealed class SerializationContext
{
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private static readonly SerializationContext <Default>k__BackingField; //Field offset: 0x0
	private readonly IDictionary<Type, IFirestoreInternalConverter> _customConverters; //Field offset: 0x10

	internal static SerializationContext Default
	{
		[CompilerGenerated]
		internal get { } //Length: 88
	}

	private static SerializationContext() { }

	internal SerializationContext(ConverterRegistry converterRegistry) { }

	[CompilerGenerated]
	internal static SerializationContext get_Default() { }

	internal IFirestoreInternalConverter GetConverter(Type targetType) { }

}


namespace Firebase.Firestore.Converters;

internal sealed class AttributedTypeConverter : MapConverterBase
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Func<ConstructorInfo, Boolean> <>9__5_1; //Field offset: 0x8

		private static <>c() { }

		public <>c() { }

		internal bool <CreateObjectCreator>b__5_1(ConstructorInfo c) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass4_0
	{
		public string firestoreName; //Field offset: 0x10

		public <>c__DisplayClass4_0() { }

		internal bool <.ctor>b__0(AttributedProperty p) { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass5_0
	{
		public Type type; //Field offset: 0x10

		public <>c__DisplayClass5_0() { }

		internal object <CreateObjectCreator>b__0() { }

	}

	[CompilerGenerated]
	private sealed class <>c__DisplayClass5_1
	{
		public ConstructorInfo ctor; //Field offset: 0x10

		public <>c__DisplayClass5_1() { }

		internal object <CreateObjectCreator>b__2() { }

	}

	private sealed class AttributedProperty
	{
		private readonly PropertyInfo _propertyInfo; //Field offset: 0x10
		private FieldValueProxy _sentinelValue; //Field offset: 0x18
		private readonly IFirestoreInternalConverter _converter; //Field offset: 0x20
		internal readonly string FirestoreName; //Field offset: 0x28

		internal bool CanRead
		{
			internal get { } //Length: 32
		}

		internal bool CanWrite
		{
			internal get { } //Length: 32
		}

		internal bool IsNullableValue
		{
			internal get { } //Length: 236
		}

		internal AttributedProperty(PropertyInfo property, FirestorePropertyAttribute attribute) { }

		internal bool get_CanRead() { }

		internal bool get_CanWrite() { }

		internal bool get_IsNullableValue() { }

		internal FieldValueProxy GetSerializedValue(SerializationContext context, object obj) { }

		internal void SetValue(DeserializationContext context, FieldValueProxy value, object target) { }

	}

	private readonly Dictionary<String, AttributedProperty> _writableProperties; //Field offset: 0x18
	private readonly List<AttributedProperty> _readableProperties; //Field offset: 0x20
	private readonly Func<Object> _createInstance; //Field offset: 0x28
	private readonly FirestoreDataAttribute _attribute; //Field offset: 0x30

	private AttributedTypeConverter(Type targetType, FirestoreDataAttribute attribute) { }

	private static Func<Object> CreateObjectCreator(Type type) { }

	public virtual object DeserializeMap(DeserializationContext context, FieldValueProxy mapValue) { }

	internal static IFirestoreInternalConverter ForType(Type targetType) { }

	public virtual void SerializeMap(SerializationContext context, object value, IDictionary<String, FieldValueProxy> map) { }

}


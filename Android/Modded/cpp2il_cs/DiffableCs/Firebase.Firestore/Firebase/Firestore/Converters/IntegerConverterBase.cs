namespace Firebase.Firestore.Converters;

internal abstract class IntegerConverterBase : ConverterBase
{

	internal IntegerConverterBase(Type type) { }

	protected virtual object DeserializeDouble(DeserializationContext context, double value) { }

}


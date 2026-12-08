namespace UnityEngine.Purchasing.Utilities;

internal static class UnityUtilContainer
{
	[Nullable(2)]
	private static UnityUtil s_UnityUtilInstance; //Field offset: 0x0

	[NullableContext(1)]
	internal static UnityUtil Instance() { }

	[RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType::SubsystemRegistration (4))]
	private static void ResetStaticsOnLoad() { }

}


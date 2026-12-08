namespace Purchasing.Utilities;

public static class StoreKitSelector
{
	public static bool forceStoreKit1; //Field offset: 0x0
	private static bool s_StoreKitSelected; //Field offset: 0x1
	private static bool s_UseStoreKit1; //Field offset: 0x2

	private static StoreKitSelector() { }

	private static bool ComputeUseStoreKit1() { }

	private static int ExtractFirstInteger(string s) { }

	public static bool UseStoreKit1() { }

}


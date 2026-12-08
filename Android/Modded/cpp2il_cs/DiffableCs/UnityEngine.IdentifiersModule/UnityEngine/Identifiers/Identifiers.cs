namespace UnityEngine.Identifiers;

[NativeHeader("Modules/Identifiers/Identifiers.h")]
public static class Identifiers
{

	public static string installationId
	{
		 get { } //Length: 4
	}

	public static string get_installationId() { }

	[FreeFunction("UnityEngine_Identifiers_GetInstallationId")]
	private static string GetInstallationId() { }

	private static void GetInstallationId_Injected(out ManagedSpanWrapper ret) { }

}


namespace UnityEngine.UnityConsent;

[NativeHeader("Modules/UnityConsent/EndUserConsent.h")]
public static class EndUserConsent
{
	[CompilerGenerated]
	[DebuggerBrowsable(DebuggerBrowsableState::Never (0))]
	private static Action<ConsentState> consentStateChanged; //Field offset: 0x0

	[NativeMethod("GetConsentStateStatic")]
	public static ConsentState GetConsentState() { }

	private static void GetConsentState_Injected(out ConsentState ret) { }

	[RequiredByNativeCode]
	private static void OnConsentStateChanged() { }

}


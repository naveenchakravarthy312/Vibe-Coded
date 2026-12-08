namespace UnityEngine.UnityConsent;

public struct ConsentState
{
	public ConsentStatus AdsIntent; //Field offset: 0x0
	public ConsentStatus AnalyticsIntent; //Field offset: 0x4

	public ConsentState() { }

	public virtual string ToString() { }

}


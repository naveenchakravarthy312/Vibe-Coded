namespace UnityEngine.Purchasing.GoogleBilling.Models;

internal abstract class BillingClientBase : IBillingClientBase
{
	private const string k_AndroidBillingClientClassName = "com.android.billingclient.api.BillingClient"; //Field offset: 0x0
	private static AndroidJavaClass s_BillingClientClass; //Field offset: 0x0
	[CompilerGenerated]
	private AndroidJavaObject <m_BillingClient>k__BackingField; //Field offset: 0x10
	protected string m_ObfuscatedAccountId; //Field offset: 0x18
	protected string m_ObfuscatedProfileId; //Field offset: 0x20
	[CompilerGenerated]
	private readonly IUtil <m_Util>k__BackingField; //Field offset: 0x28
	[CompilerGenerated]
	private readonly ITelemetryDiagnostics <m_TelemetryDiagnostics>k__BackingField; //Field offset: 0x30

	protected AndroidJavaObject m_BillingClient
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	protected ITelemetryDiagnostics m_TelemetryDiagnostics
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	protected IUtil m_Util
	{
		[CompilerGenerated]
		 get { } //Length: 8
	}

	protected BillingClientBase(IUtil util, ITelemetryDiagnostics telemetryDiagnostics) { }

	public override void EndConnection() { }

	[CompilerGenerated]
	protected AndroidJavaObject get_m_BillingClient() { }

	[CompilerGenerated]
	protected ITelemetryDiagnostics get_m_TelemetryDiagnostics() { }

	[CompilerGenerated]
	protected IUtil get_m_Util() { }

	internal static AndroidJavaClass GetBillingClientClass() { }

	public override GoogleBillingConnectionState GetConnectionState() { }

	public override bool IsReady() { }

	[CompilerGenerated]
	protected void set_m_BillingClient(AndroidJavaObject value) { }

	public override void StartConnection(IBillingClientStateListener billingClientStateListener) { }

}


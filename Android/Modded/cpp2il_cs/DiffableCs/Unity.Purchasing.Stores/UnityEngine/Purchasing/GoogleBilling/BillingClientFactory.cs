namespace UnityEngine.Purchasing.GoogleBilling;

[Nullable(0)]
[NullableContext(1)]
internal class BillingClientFactory : IBillingClientFactory
{
	[Nullable(2)]
	internal static BillingClientFactory s_Instance; //Field offset: 0x0
	[CompilerGenerated]
	private readonly IUtil <m_Util>k__BackingField; //Field offset: 0x10
	[CompilerGenerated]
	private readonly ITelemetryDiagnostics <m_TelemetryDiagnostics>k__BackingField; //Field offset: 0x18

	internal ITelemetryDiagnostics m_TelemetryDiagnostics
	{
		[CompilerGenerated]
		internal get { } //Length: 8
	}

	internal IUtil m_Util
	{
		[CompilerGenerated]
		internal get { } //Length: 8
	}

	private BillingClientFactory(IUtil util, ITelemetryDiagnostics telemetryDiagnostics) { }

	public override IExternalBillingProgramClientInternal CreateExternalBillingProgramClient() { }

	[CompilerGenerated]
	internal ITelemetryDiagnostics get_m_TelemetryDiagnostics() { }

	[CompilerGenerated]
	internal IUtil get_m_Util() { }

	internal static BillingClientFactory Instance() { }

}


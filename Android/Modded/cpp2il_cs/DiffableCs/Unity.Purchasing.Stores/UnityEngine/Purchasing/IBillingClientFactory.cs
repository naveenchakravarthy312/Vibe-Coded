namespace UnityEngine.Purchasing;

internal interface IBillingClientFactory
{

	public IExternalBillingProgramClientInternal CreateExternalBillingProgramClient() { }

}


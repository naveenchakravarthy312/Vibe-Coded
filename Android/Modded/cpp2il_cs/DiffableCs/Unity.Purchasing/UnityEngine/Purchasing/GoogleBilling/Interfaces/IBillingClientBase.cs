namespace UnityEngine.Purchasing.GoogleBilling.Interfaces;

internal interface IBillingClientBase
{

	public void EndConnection() { }

	public GoogleBillingConnectionState GetConnectionState() { }

	public bool IsReady() { }

	public void StartConnection(IBillingClientStateListener billingClientStateListener) { }

}


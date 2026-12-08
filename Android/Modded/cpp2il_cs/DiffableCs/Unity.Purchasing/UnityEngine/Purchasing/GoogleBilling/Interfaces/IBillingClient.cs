namespace UnityEngine.Purchasing.GoogleBilling.Interfaces;

internal interface IBillingClient : IBillingClientBase
{

	public void AcknowledgePurchase(string purchaseToken, Action<IGoogleBillingResult> onAcknowledge) { }

	public void ConsumeAsync(string purchaseToken, Action<IGoogleBillingResult> onConsume) { }

	public AndroidJavaObject LaunchBillingFlow(AndroidJavaObject productDetails, string oldPurchaseToken, Nullable<GooglePlayReplacementMode> replacementMode) { }

	public void QueryProductDetailsAsync(List<String> skus, string type, Action<IGoogleBillingResult, List`1<AndroidJavaObject>> onProductDetailsResponseAction) { }

	public void QueryPurchasesAsync(string skuType, Action<IGoogleBillingResult, IEnumerable`1<AndroidJavaObject>> onQueryPurchasesResponse) { }

	public void SetObfuscationAccountId(string obfuscationAccountId) { }

	public void SetObfuscationProfileId(string obfuscationProfileId) { }

}


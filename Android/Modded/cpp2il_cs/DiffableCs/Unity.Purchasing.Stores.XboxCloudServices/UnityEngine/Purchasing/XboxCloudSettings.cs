namespace UnityEngine.Purchasing;

public class XboxCloudSettings : ScriptableObject
{
	public const string k_AssetName = "XboxCloudSettings"; //Field offset: 0x0
	[SerializeField]
	private bool m_EnablePurchaseValidation; //Field offset: 0x18
	[SerializeField]
	private string m_CloudCodeModuleName; //Field offset: 0x20
	[SerializeField]
	private string m_ServiceTicketFunctionName; //Field offset: 0x28
	[SerializeField]
	private string m_ValidatePurchaseFunctionName; //Field offset: 0x30

	public string CloudCodeModuleName
	{
		 get { } //Length: 8
	}

	public bool EnablePurchaseValidation
	{
		 get { } //Length: 8
	}

	public string ServiceTicketFunctionName
	{
		 get { } //Length: 8
	}

	public string ValidatePurchaseFunctionName
	{
		 get { } //Length: 8
	}

	public XboxCloudSettings() { }

	public string get_CloudCodeModuleName() { }

	public bool get_EnablePurchaseValidation() { }

	public string get_ServiceTicketFunctionName() { }

	public string get_ValidatePurchaseFunctionName() { }

}


namespace UnityEngine.Purchasing.Security;

[Obsolete("This API is deprecated. Please upgrade to the new APIs introduced in IAP v5. For more information, visit the IAP manual: https://docs.unity.com/ugs/en-us/manual/iap/manual/upgrade-to-iap-v5", False)]
public class AppleValidator
{
	private X509Cert cert; //Field offset: 0x10
	private AppleReceiptParser parser; //Field offset: 0x18

	public AppleValidator(Byte[] appleRootCertificate) { }

	public AppleReceipt Validate(Byte[] receiptData) { }

}


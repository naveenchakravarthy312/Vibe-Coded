namespace UnityEngine.Purchasing.Security;

public class CrossPlatformValidator
{
	private static bool useStoreKit1; //Field offset: 0x0
	private GooglePlayValidator google; //Field offset: 0x10
	private AppleValidator apple; //Field offset: 0x18
	private string googleBundleId; //Field offset: 0x20
	private string appleBundleId; //Field offset: 0x28

	private static CrossPlatformValidator() { }

	public CrossPlatformValidator(Byte[] googlePublicKey, string googleBundleId) { }

	[Obsolete("Use the CrossPlatformValidator for Google Play Store and Apple App Store only.")]
	public CrossPlatformValidator(Byte[] googlePublicKey, Byte[] appleRootCert, string appBundleId) { }

	[Obsolete("Use the CrossPlatformValidator for Google Play Store and Apple App Store only.")]
	public CrossPlatformValidator(Byte[] googlePublicKey, Byte[] appleRootCert, Byte[] unityChannelPublicKey_not_used, string appBundleId) { }

	public CrossPlatformValidator(Byte[] googlePublicKey, Byte[] appleRootCert, string googleBundleId, string appleBundleId) { }

	[Obsolete("Use the CrossPlatformValidator for Google Play Store only.")]
	public CrossPlatformValidator(Byte[] googlePublicKey, Byte[] appleRootCert, Byte[] unityChannelPublicKey_not_used, string googleBundleId, string appleBundleId, string xiaomiBundleId_not_used) { }

	public IPurchaseReceipt[] Validate(string unityIAPReceipt) { }

}


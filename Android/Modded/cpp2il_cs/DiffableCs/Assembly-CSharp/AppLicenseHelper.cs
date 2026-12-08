//Type is in global namespace

public class AppLicenseHelper : MonoBehaviour
{
	private AndroidJavaClass appLicenseHelper; //Field offset: 0x20
	private AndroidJavaClass appLicense; //Field offset: 0x28
	private long nonce; //Field offset: 0x30
	public string publicKey_Base64; //Field offset: 0x38

	public AppLicenseHelper() { }

	public void InitializeAppLicensing() { }

	public void SetAppLicenseResponseCode(string responseCode) { }

	public void SetAppLicenseSignData(string signDate) { }

	public void SetAppLicenseSignture(string signture) { }

	private void Start() { }

}


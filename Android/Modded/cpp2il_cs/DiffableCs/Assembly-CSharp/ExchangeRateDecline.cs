//Type is in global namespace

public class ExchangeRateDecline : MonoBehaviour
{
	public static ExchangeRateDecline ins; //Field offset: 0x0
	private static byte _declinePercentage; //Field offset: 0x8

	public ExchangeRateDecline() { }

	private void Awake() { }

	public static byte GetDeclinePercentage() { }

	public void LoadDeclinePercentage() { }

	public void SaveDeclinePercentage() { }

	public void SetDeclinePercentage(byte newPercentage) { }

}


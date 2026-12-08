//Type is in global namespace

public class AdsCounter : MonoBehaviour
{
	public static AdsCounter ins; //Field offset: 0x0
	private int watchedAds; //Field offset: 0x20
	public int today; //Field offset: 0x24

	public AdsCounter() { }

	private void Awake() { }

	public int GetWatchedAds() { }

	public void LoadWatchedAdsCount() { }

	public void ResetWatchedAds() { }

	public void SaveWatchedAdsCount() { }

	public void SetWatchedAds() { }

}


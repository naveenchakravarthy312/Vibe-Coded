//Type is in global namespace

public class OptimizationResolution : MonoBehaviour
{
	public Camera mainCamera; //Field offset: 0x20
	public int targetWidth; //Field offset: 0x28
	public float pixelsToIUnits; //Field offset: 0x2C
	public GameObject layoutCanvas; //Field offset: 0x30
	public GameObject Slider; //Field offset: 0x38
	public GameObject SliderPos; //Field offset: 0x40
	public GameObject currencyPos; //Field offset: 0x48
	public GameObject Coin; //Field offset: 0x50
	public GameObject CoinPos; //Field offset: 0x58
	private Vector3 sliderPos_position; //Field offset: 0x60
	private Vector3 coinPos_position; //Field offset: 0x6C
	private Vector3 currencyPos_position; //Field offset: 0x78

	public OptimizationResolution() { }

	private void Awake() { }

	public float CalculateDp() { }

	public static bool ExactResolution177() { }

	public static bool HighAspect() { }

	public void IncreaseOrthoSize() { }

	public static bool IpadResolution() { }

	public static bool MediumWideApect() { }

	public void SetCameraorthographicSize() { }

	public void setLeaderboardMinMaxAnchors(float newMinAnchor, float newMaxAnchor) { }

	public void SetSliderCoinPlacemanet(float offset = 0) { }

	public static bool TooHighAspect() { }

	public static bool TooWideAspect() { }

	private void Update() { }

}


namespace LimitedTimeOffer;

public class LimitedTimeOfferManager : MonoBehaviour
{
	public static LimitedTimeOfferManager ins; //Field offset: 0x0
	public Transform parentOfPrizes; //Field offset: 0x20
	public GameObject prizePrefab; //Field offset: 0x28
	public Sprite[] prizesSprites; //Field offset: 0x30
	public String[] prizesDescription; //Field offset: 0x38
	public Text diamondCount; //Field offset: 0x40
	public Text discountPercent; //Field offset: 0x48
	public Text discountPrice; //Field offset: 0x50
	public Text oldPrice; //Field offset: 0x58
	public Text remainingTime; //Field offset: 0x60
	public Button buyLimitedOffer; //Field offset: 0x68
	public double originalPrice; //Field offset: 0x70
	public float timeRemaining; //Field offset: 0x78
	public LimitedOfferResult result; //Field offset: 0x80

	public LimitedTimeOfferManager() { }

	private void Awake() { }

	private void CreateFromCallback() { }

	public void GiveLimitedTimeOfferPrize() { }

	public void OnClickedBuy() { }

	private void Start() { }

	private void TimeRemaining() { }

	private void Update() { }

}


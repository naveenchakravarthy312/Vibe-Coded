namespace TycoonBooster.Gui;

public class OfflineEarningGuiController : MonoBehaviour, IItemController
{
	public static OfflineEarningGuiController ins; //Field offset: 0x0
	public Text previousPercentage; //Field offset: 0x20
	public Text nextPercentage; //Field offset: 0x28
	public Text QuantityNeeded; //Field offset: 0x30
	public Text level; //Field offset: 0x38
	public Text carLevel; //Field offset: 0x40
	public Text description; //Field offset: 0x48
	public Button BuyButton; //Field offset: 0x50
	public Image carImage; //Field offset: 0x58
	public GameObject TopLevelImage; //Field offset: 0x60
	public GameObject rightPart; //Field offset: 0x68
	public GameObject Arrow; //Field offset: 0x70
	[CompilerGenerated]
	private float <increaseValue>k__BackingField; //Field offset: 0x78

	public override float increaseValue
	{
		[CompilerGenerated]
		 get { } //Length: 8
		[CompilerGenerated]
		 set { } //Length: 8
	}

	public OfflineEarningGuiController() { }

	private void Awake() { }

	public override void CheckBuyingPossibility(int howManyCarsWeHave) { }

	[CompilerGenerated]
	public override float get_increaseValue() { }

	public override void OnBuyClick() { }

	private void OnEnable() { }

	[CompilerGenerated]
	public override void set_increaseValue(float value) { }

	public override void SetInfoForLastLevel() { }

	public override void UpdateStats() { }

}


//Type is in global namespace

public class GoldManager : MonoBehaviour
{
	public static GoldManager ins; //Field offset: 0x0
	public static int exchangeRate; //Field offset: 0x8
	private static double quantity; //Field offset: 0x10

	public GoldManager() { }

	public static void Add(double _quantity) { }

	private void Awake() { }

	public static void Exchange(double goldQuantity) { }

	public static double GetQuantity() { }

	public static bool HasEnoughCoinForExchange(double goldQuantity) { }

	public void LoadGold() { }

	public static double MaxGoldCanExchange() { }

	public static void Reduce(double _quantity) { }

	public void SaveGold() { }

	public void SetExchangeRate() { }

	private void Start() { }

}


//Type is in global namespace

public class AllCarsOff : MonoBehaviour
{
	public static AllCarsOff ins; //Field offset: 0x0
	private static byte _offRate; //Field offset: 0x8

	public AllCarsOff() { }

	private void Awake() { }

	public static byte GetOffRate() { }

	public void LoadOffRate() { }

	public void SaveOffRate() { }

	public void SetOffRatePercentage(byte newPercentage) { }

}


//Type is in global namespace

public class AllCarsSpeed : MonoBehaviour
{
	public static AllCarsSpeed ins; //Field offset: 0x0
	private static byte _increasementPercentage; //Field offset: 0x8

	public AllCarsSpeed() { }

	private void Awake() { }

	public static byte GetIncreasementPercentage() { }

	public void LoadDeclinePercentage() { }

	public void SaveDeclinePercentage() { }

	public void SetIncreasementPercentage(byte newPercentage) { }

}


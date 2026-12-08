namespace GooglePlayGames.OurUtils;

public class NearbyHelperObject : MonoBehaviour
{
	private static NearbyHelperObject instance; //Field offset: 0x0
	private static double mAdvertisingRemaining; //Field offset: 0x8
	private static double mDiscoveryRemaining; //Field offset: 0x10
	private static INearbyConnectionClient mClient; //Field offset: 0x18

	public NearbyHelperObject() { }

	public void Awake() { }

	public static void CreateObject(INearbyConnectionClient client) { }

	public void OnDisable() { }

	public static void StartAdvertisingTimer(Nullable<TimeSpan> span) { }

	public static void StartDiscoveryTimer(Nullable<TimeSpan> span) { }

	private static double ToSeconds(Nullable<TimeSpan> span) { }

	public void Update() { }

}


//Type is in global namespace

public class MemberShipManager : MonoBehaviour
{
	public static MemberShipManager ins; //Field offset: 0x0
	private static bool membershipActivated; //Field offset: 0x8
	public static int dailyDiamonds; //Field offset: 0xC
	private float remainingTime; //Field offset: 0x20
	private double expiredTime; //Field offset: 0x28
	private bool isMember; //Field offset: 0x30
	public string memberSku; //Field offset: 0x38
	public string memberPrice; //Field offset: 0x40
	public string memberDuration; //Field offset: 0x48
	public bool memberActive; //Field offset: 0x50

	private static MemberShipManager() { }

	public MemberShipManager() { }

	[CompilerGenerated]
	private void <LoadMembershipData>b__17_0(MemberShipUtilities callback) { }

	public void ActiveMemberShip(bool addDiamond = false) { }

	public void AddDailyDiamond() { }

	private void Awake() { }

	public bool GetIsMember() { }

	public double GetSubscriptionExpiredTime() { }

	public float GetSubscriptionRemainigTime() { }

	public void IncreaseAirLine() { }

	public void IncreaseAllCarsSpeed() { }

	public void IncreaseParkingLot() { }

	public void LoadIsMember() { }

	public void LoadMembershipData() { }

	public void LoadMemberShipData(bool addDiamond = false) { }

	public void RemoveMemberShipData() { }

	public void SaveMemberShipData() { }

	public void SetSubscriptionExpiredTime(double time) { }

	public void SetSubscriptionRemainingTime(float time) { }

	private void Start() { }

	public void StartMemberSignIn() { }

}


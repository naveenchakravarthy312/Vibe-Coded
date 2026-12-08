//Type is in global namespace

public class VideoVariablesContainer : MonoBehaviour
{
	public static VideoVariablesContainer ins; //Field offset: 0x0
	public static float intervalInSeconds; //Field offset: 0x8
	public static readonly float intervalInSecondsDefault; //Field offset: 0xC
	public float newVideoTime; //Field offset: 0x20
	public long lastShowAds; //Field offset: 0x28
	public float freeTimeCounter; //Field offset: 0x30
	public float timeInSeconds; //Field offset: 0x34
	public float rewardBoxTimer; //Field offset: 0x38
	public readonly float timeInSecondsDefault; //Field offset: 0x3C
	public readonly float rewardBoxTimerDefault; //Field offset: 0x40
	public readonly float freeTimeCounterDefault; //Field offset: 0x44
	public int lastUnlockedMinigameLvl; //Field offset: 0x48
	public bool startSpecialCounter; //Field offset: 0x4C

	private static VideoVariablesContainer() { }

	public VideoVariablesContainer() { }

	private void Awake() { }

	private void Update() { }

}


//Type is in global namespace

public class BackgroundFadeManager : MonoBehaviour
{
	public List<BackgroundRandomOffBike> bfmGroupA; //Field offset: 0x20
	public List<BackgroundRandomOffBike> bfmGroupB; //Field offset: 0x28
	private float startTime; //Field offset: 0x30
	private float Rate; //Field offset: 0x34
	private int hideIndex; //Field offset: 0x38
	private int random; //Field offset: 0x3C

	public BackgroundFadeManager() { }

	private void OnEnable() { }

	private void Update() { }

}


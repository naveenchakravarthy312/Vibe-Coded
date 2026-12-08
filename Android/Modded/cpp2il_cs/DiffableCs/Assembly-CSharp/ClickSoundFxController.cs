//Type is in global namespace

public class ClickSoundFxController : MonoBehaviour
{
	public static ClickSoundFxController ins; //Field offset: 0x0
	public AudioClip clickFx; //Field offset: 0x20
	private AudioSource audioSource; //Field offset: 0x28

	public ClickSoundFxController() { }

	private void Awake() { }

	public void playSoundFx() { }

}


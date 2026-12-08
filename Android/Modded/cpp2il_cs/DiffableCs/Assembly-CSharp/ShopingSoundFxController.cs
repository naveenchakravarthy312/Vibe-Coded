//Type is in global namespace

public class ShopingSoundFxController : MonoBehaviour
{
	public static ShopingSoundFxController ins; //Field offset: 0x0
	public AudioClip shopingFx; //Field offset: 0x20
	private AudioSource audioSource; //Field offset: 0x28

	public ShopingSoundFxController() { }

	private void Awake() { }

	public void playSoundFx() { }

}


//Type is in global namespace

public class MergeSoundFxController : MonoBehaviour
{
	public static MergeSoundFxController ins; //Field offset: 0x0
	public AudioClip mergeSameFx; //Field offset: 0x20
	public AudioClip mergeOtherFx; //Field offset: 0x28

	public MergeSoundFxController() { }

	private void Awake() { }

}


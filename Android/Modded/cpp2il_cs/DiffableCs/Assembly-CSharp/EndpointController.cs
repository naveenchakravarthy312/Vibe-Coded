//Type is in global namespace

public class EndpointController : MonoBehaviour
{
	public static EndpointController ins; //Field offset: 0x0
	public Animator _animator; //Field offset: 0x20
	public GameObject rewardAmountAfterRoundPrefab; //Field offset: 0x28
	public AudioClip endpointFx; //Field offset: 0x30
	private AudioSource audioSource; //Field offset: 0x38
	private ParticlePoolManager _ParticlePool; //Field offset: 0x40

	public EndpointController() { }

	private void Awake() { }

	public void PlayEndlineSoundFx() { }

	public void ShowCoinIndicator(double CoinEarning, Vector3 position) { }

	public void ShowCoinParticle() { }

	private void Start() { }

}


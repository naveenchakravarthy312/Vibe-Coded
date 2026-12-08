//Type is in global namespace

public class ParticleController : MonoBehaviour
{
	public ParticleSystem turboParticle; //Field offset: 0x20
	private GradientColorKey[] colorKey; //Field offset: 0x28
	private GradientAlphaKey[] alphaKey; //Field offset: 0x30

	public ParticleController() { }

	private void Awake() { }

	public void SetParticleColor(string hexColor) { }

	public void SetSortOrder(int order) { }

	public void SetStartLifeTime(float speed) { }

}


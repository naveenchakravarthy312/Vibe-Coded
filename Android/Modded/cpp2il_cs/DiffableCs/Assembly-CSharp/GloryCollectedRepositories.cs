//Type is in global namespace

public class GloryCollectedRepositories : MonoBehaviour
{
	public static GloryCollectedRepositories ins; //Field offset: 0x0
	public Image[] gloryImage; //Field offset: 0x20

	public GloryCollectedRepositories() { }

	private void Awake() { }

	public Sprite GetGloryImage(ENUM_gloryRanking gloryQuets) { }

	public Sprite GetGloryImageByIndex(int i) { }

}


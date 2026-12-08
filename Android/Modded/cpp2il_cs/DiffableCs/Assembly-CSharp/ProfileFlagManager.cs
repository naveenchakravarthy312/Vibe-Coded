//Type is in global namespace

public class ProfileFlagManager : MonoBehaviour
{
	[CompilerGenerated]
	private sealed class <>c
	{
		public static readonly <>c <>9; //Field offset: 0x0
		public static Action<Dictionary`2<String, String>> <>9__10_0; //Field offset: 0x8

		private static <>c() { }

		public <>c() { }

		internal void <Start>b__10_0(Dictionary<String, String> callback) { }

	}

	public static ProfileFlagManager ins; //Field offset: 0x0
	public GameObject content; //Field offset: 0x20
	public GameObject itemPrefab; //Field offset: 0x28
	private int picLoadedCounter; //Field offset: 0x30
	public Sprite[] profiles; //Field offset: 0x38
	private int length; //Field offset: 0x40
	private int loadedPic; //Field offset: 0x44
	private int eachScroll; //Field offset: 0x48
	private bool anyMoreFlag; //Field offset: 0x4C

	public ProfileFlagManager() { }

	private void Awake() { }

	public void CleanContent() { }

	public void LoadPictureFromStorage() { }

	public void LoadProfileGallery() { }

	private void Start() { }

}


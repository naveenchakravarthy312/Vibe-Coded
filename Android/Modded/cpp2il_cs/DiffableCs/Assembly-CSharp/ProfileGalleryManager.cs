//Type is in global namespace

public class ProfileGalleryManager : MonoBehaviour
{
	public static ProfileGalleryManager ins; //Field offset: 0x0
	public GameObject content; //Field offset: 0x20
	public GameObject itemPrefab; //Field offset: 0x28
	public Sprite[] profiles; //Field offset: 0x30
	private int length; //Field offset: 0x38
	private int loadedPic; //Field offset: 0x3C

	public ProfileGalleryManager() { }

	private void Awake() { }

	public void CleanContent() { }

	public void LoadPictureFromStorage() { }

	public void LoadProfileGallery() { }

	public void SetRandomProfilePicture() { }

	private void Start() { }

}


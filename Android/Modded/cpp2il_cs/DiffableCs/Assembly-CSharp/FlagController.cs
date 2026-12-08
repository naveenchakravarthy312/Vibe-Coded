//Type is in global namespace

public class FlagController : MonoBehaviour
{
	public int changeCollor; //Field offset: 0x20
	public Image flagPicture; //Field offset: 0x28
	public int id; //Field offset: 0x30
	public Text countryNameText; //Field offset: 0x38

	public FlagController() { }

	public void ChangeFlagPicture() { }

	public void SetPictureAndId(Sprite pic, int id, float chngCollorR, float chngCollorG, float chngCollorB) { }

}


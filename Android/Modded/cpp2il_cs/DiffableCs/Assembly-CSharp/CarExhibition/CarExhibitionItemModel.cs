namespace CarExhibition;

public class CarExhibitionItemModel : MonoBehaviour
{
	public Text id; //Field offset: 0x20
	public Text description; //Field offset: 0x28
	public Button buyButton; //Field offset: 0x30
	public Image carImage; //Field offset: 0x38
	public Text carName; //Field offset: 0x40
	public Text earning; //Field offset: 0x48
	public Text price; //Field offset: 0x50
	public Image showroomF; //Field offset: 0x58
	public Image percentImage; //Field offset: 0x60
	public Text oldPrice; //Field offset: 0x68
	public Text offPercent; //Field offset: 0x70

	public CarExhibitionItemModel() { }

}


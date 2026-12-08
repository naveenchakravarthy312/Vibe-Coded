//Type is in global namespace

public class SingleParkLotController : MonoBehaviour
{
	public int index; //Field offset: 0x20
	public TextMesh plateNumber; //Field offset: 0x28
	public SpriteRenderer bigPlate; //Field offset: 0x30

	public SingleParkLotController() { }

	private void Awake() { }

	public void SetEmptyPlate() { }

	public void SetPlateNumber(int number) { }

}


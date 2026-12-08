//Type is in global namespace

public class SizeManager : MonoBehaviour
{
	public const int baseHeight = 2560; //Field offset: 0x0
	public const int baseWidth = 1600; //Field offset: 0x0
	public GameObject parentCanves; //Field offset: 0x20
	public RectTransform topDark; //Field offset: 0x28
	public RectTransform bottomDark; //Field offset: 0x30
	public RectTransform leftDark; //Field offset: 0x38
	public RectTransform rightDark; //Field offset: 0x40

	public SizeManager() { }

	private bool SizeAreEqual(float size1, float size2) { }

	private void Start() { }

}


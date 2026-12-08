//Type is in global namespace

[ExecuteInEditMode]
public class SpriteOutline : MonoBehaviour
{
	public Color color; //Field offset: 0x20
	[Range(0, 16)]
	public int outlineSize; //Field offset: 0x30
	private SpriteRenderer spriteRenderer; //Field offset: 0x38

	public SpriteOutline() { }

	private void OnDisable() { }

	private void OnEnable() { }

	private void Update() { }

	private void UpdateOutline(bool outline) { }

}


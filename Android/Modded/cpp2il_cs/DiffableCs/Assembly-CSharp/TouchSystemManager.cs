//Type is in global namespace

public class TouchSystemManager : MonoBehaviour
{
	[SerializeField]
	private Camera mainCamera; //Field offset: 0x20
	private float distance; //Field offset: 0x28
	private bool dragging; //Field offset: 0x2C
	private Vector3 offset; //Field offset: 0x30
	private Transform toDrag; //Field offset: 0x40
	public GameObject[] touchedObj; //Field offset: 0x48

	public TouchSystemManager() { }

	private void Update() { }

}


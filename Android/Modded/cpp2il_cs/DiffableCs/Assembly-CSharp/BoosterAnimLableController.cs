//Type is in global namespace

public class BoosterAnimLableController : MonoBehaviour
{
	[SerializeField]
	private GameObject[] icon; //Field offset: 0x20
	[SerializeField]
	private Transform iconParent; //Field offset: 0x28

	public BoosterAnimLableController() { }

	private void OnDisable() { }

	public void SetIcon(int iconIndex) { }

}


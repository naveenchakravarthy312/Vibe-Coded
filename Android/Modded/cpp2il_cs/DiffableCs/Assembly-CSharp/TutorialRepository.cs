//Type is in global namespace

public class TutorialRepository : MonoBehaviour
{
	public static TutorialRepository ins; //Field offset: 0x0
	public STRUCT_tutorial[] tutorial; //Field offset: 0x20

	public TutorialRepository() { }

	private void Awake() { }

	public STRUCT_tutorial[] GetAllTutorials() { }

	public STRUCT_tutorial GetTutorialByIndex(int tutorialId) { }

}


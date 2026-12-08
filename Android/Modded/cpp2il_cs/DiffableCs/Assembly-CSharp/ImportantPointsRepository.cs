//Type is in global namespace

public class ImportantPointsRepository : MonoBehaviour
{
	public static ImportantPointsRepository ins; //Field offset: 0x0
	public Transform raceStartPoint; //Field offset: 0x20
	public Transform CenterOfGame; //Field offset: 0x28
	public Transform startPointBox; //Field offset: 0x30
	public Transform diamond; //Field offset: 0x38
	public Transform diamondCollectParent; //Field offset: 0x40
	public Transform topCoin; //Field offset: 0x48
	public Transform centerCoin; //Field offset: 0x50

	public ImportantPointsRepository() { }

	private void Awake() { }

}


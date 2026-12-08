//Type is in global namespace

public class LevelRepository : MonoBehaviour
{
	public static LevelRepository ins; //Field offset: 0x0
	public STRUCT_level[] levels; //Field offset: 0x20
	public string assetsUrl; //Field offset: 0x28

	public LevelRepository() { }

	private void Awake() { }

	public int GetDiamondLevelByIndex(int levelIndex) { }

	public STRUCT_level GetLevelByIndex(int levelIndex) { }

}


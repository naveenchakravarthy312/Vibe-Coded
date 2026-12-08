//Type is in global namespace

public class LevelManager : MonoBehaviour
{
	public static LevelManager ins; //Field offset: 0x0
	[SerializeField]
	private STRUCT_level currentLevel; //Field offset: 0x20
	private double currentXp; //Field offset: 0x40

	public LevelManager() { }

	public void AddXp(int xpValue) { }

	private void Awake() { }

	public STRUCT_level GetCurrentLevel() { }

	public double GetCurrentXp() { }

	public void GotoNextLevel(int newLevelIndex) { }

	public bool IsLevelUpBeforeAddXp(int xpValue) { }

	public void LoadCurrentLevelIndexAndXp() { }

	public void SaveCurrentLevelIndexAndXp() { }

	private void UpdateLevelBarHud(int levelindex, double currentXp, double allXp) { }

}


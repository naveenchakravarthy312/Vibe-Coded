namespace DiamondShop;

public class DiamondShopNewManager : MonoBehaviour
{
	public static DiamondShopNewManager ins; //Field offset: 0x0
	public DiamondShopResult diamondShopResult; //Field offset: 0x20
	public DiamondShopNewHud diamondHud; //Field offset: 0x28
	public bool resultLoaded; //Field offset: 0x30

	public DiamondShopNewManager() { }

	private void Awake() { }

	public void LoadData() { }

	private void OnEnable() { }

	private void Start() { }

}


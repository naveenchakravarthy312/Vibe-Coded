//Type is in global namespace

public class BoostManager : MonoBehaviour
{
	public Text FourDayCostTxt; //Field offset: 0x20
	public Text OneDayCostTxt; //Field offset: 0x28
	public Text TwoDayCostTxt; //Field offset: 0x30

	public BoostManager() { }

	public void FourDayWrap() { }

	public void OneDayWrap() { }

	private void OnEnable() { }

	public void TwoDayWrap() { }

	public void UpdateCosts(string _fourDayCost, string _oneDayCost, string _twoDayCost) { }

}


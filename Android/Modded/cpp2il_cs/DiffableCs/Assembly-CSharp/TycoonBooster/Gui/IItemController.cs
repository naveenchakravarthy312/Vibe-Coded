namespace TycoonBooster.Gui;

public interface IItemController
{

	public float increaseValue
	{
		 get { } //Length: 0
		 set { } //Length: 0
	}

	public void CheckBuyingPossibility(int howManyCarWeHave) { }

	public float get_increaseValue() { }

	public void OnBuyClick() { }

	public void set_increaseValue(float value) { }

	public void SetInfoForLastLevel() { }

	public void UpdateStats() { }

}


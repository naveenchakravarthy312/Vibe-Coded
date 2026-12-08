//Type is in global namespace

public class CountryRepository : MonoBehaviour
{
	public static CountryRepository ins; //Field offset: 0x0
	public static STRUCT_Counrty[] countries; //Field offset: 0x8
	public static Sprite[] sprites; //Field offset: 0x10
	public Dictionary<String, Int32> countryDic; //Field offset: 0x20
	public string counrtyAssetsUrl; //Field offset: 0x28

	public CountryRepository() { }

	private void Awake() { }

	public static STRUCT_Counrty[] GetAllCars() { }

	public static STRUCT_Counrty GetCountryByIndex(int countryIndex) { }

	public static STRUCT_Counrty GetCountryIndexByName(string cName) { }

	public Sprite GetCountrySprite(string cName) { }

}


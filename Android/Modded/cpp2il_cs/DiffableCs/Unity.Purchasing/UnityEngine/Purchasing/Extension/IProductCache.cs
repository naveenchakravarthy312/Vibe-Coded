namespace UnityEngine.Purchasing.Extension;

[NullableContext(1)]
internal interface IProductCache : IReadOnlyProductCache
{

	public Dictionary<String, Product> productsById
	{
		 get { } //Length: 0
	}

	public void Add(Product product) { }

	public void Add(List<Product> product) { }

	public Dictionary<String, Product> get_productsById() { }

	public void Remove(Product product) { }

}


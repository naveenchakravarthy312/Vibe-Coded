namespace UnityEngine.Purchasing.Extension;

[NullableContext(1)]
public interface IReadOnlyProductCache
{

	[NullableContext(2)]
	public Product Find(string productId) { }

	public Product FindOrDefault(string productId) { }

	public ReadOnlyObservableCollection<Product> GetProducts() { }

}


namespace UnityEngine.Purchasing.Extension;

[NullableContext(1)]
internal interface IReadOnlyPurchaseCache
{

	public ReadOnlyObservableCollection<Order> GetOrders() { }

}

